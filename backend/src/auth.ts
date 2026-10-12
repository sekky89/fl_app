import {
  createRemoteJWKSet,
  jwtVerify,
  type JWTVerifyGetKey,
  type JWTPayload,
} from "jose";

export interface WorkerEnv {
  VOUCHER_IMPORT_FILES: R2Bucket;
  VOUCHER_IMPORT_QUEUE: Queue;
  TENANT_A_DB: D1Database;
  TENANT_B_DB: D1Database;
  AUTH0_DOMAIN: string;
  AUTH0_AUDIENCE: string;
  TENANT_A_ORG_ID: string;
  TENANT_B_ORG_ID: string;
}

export type AuthenticatedTenant = {
  database: D1Database;
  subject: string;
  organizationId: string;
  permissions?: readonly string[];
};

const remoteKeys = new Map<string, JWTVerifyGetKey>();

function jwksFor(domain: string): JWTVerifyGetKey {
  let keys = remoteKeys.get(domain);
  if (!keys) {
    keys = createRemoteJWKSet(new URL(`https://${domain}/.well-known/jwks.json`));
    remoteKeys.set(domain, keys);
  }
  return keys;
}

function configuredIssuer(domain: string): string | null {
  if (!/^[a-z0-9.-]+$/i.test(domain) || domain.startsWith(".") || domain.endsWith(".")) {
    return null;
  }
  return `https://${domain}/`;
}

export async function authenticate(
  request: Request,
  env: WorkerEnv,
  keys?: JWTVerifyGetKey,
): Promise<AuthenticatedTenant | Response> {
  const issuer = configuredIssuer(env.AUTH0_DOMAIN);
  if (
    !issuer || !env.AUTH0_AUDIENCE || !env.TENANT_A_ORG_ID ||
    !env.TENANT_B_ORG_ID || env.TENANT_A_ORG_ID === env.TENANT_B_ORG_ID
  ) {
    return new Response("Service Unavailable", { status: 503 });
  }

  const authorization = request.headers.get("Authorization");
  const token = /^Bearer ([^\s]+)$/.exec(authorization ?? "")?.[1];
  if (!token) return new Response("Unauthorized", { status: 401 });

  let claims: JWTPayload;
  try {
    ({ payload: claims } = await jwtVerify(token, keys ?? jwksFor(env.AUTH0_DOMAIN), {
      issuer,
      audience: env.AUTH0_AUDIENCE,
      algorithms: ["RS256"],
    }));
  } catch {
    return new Response("Unauthorized", { status: 401 });
  }

  if (typeof claims.sub !== "string" || !claims.sub || typeof claims.org_id !== "string") {
    return new Response("Forbidden", { status: 403 });
  }

  const database = claims.org_id === env.TENANT_A_ORG_ID
    ? env.TENANT_A_DB
    : claims.org_id === env.TENANT_B_ORG_ID
      ? env.TENANT_B_DB
      : null;
  if (!database) return new Response("Forbidden", { status: 403 });

  const claimPermissions = Array.isArray(claims.permissions)
    ? claims.permissions.filter((value): value is string => typeof value === "string")
    : [];
  const claimScopes = typeof claims.scope === "string" ? claims.scope.split(" ") : [];
  return { database, subject: claims.sub, organizationId: claims.org_id, permissions: [...new Set([...claimPermissions, ...claimScopes])] };
}
