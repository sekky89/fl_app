import { bindings, defineConfig, triggers } from "cf/config";

function required(name: string): string {
  const value = process.env[name]?.trim();
  if (!value) throw new Error(`${name} is required for the Worker configuration`);
  return value;
}

export default defineConfig({
	worker: {
		name: "fl-app-backend-poc",
		compatibilityDate: "2026-10-04",
		entrypoint: "src/index.ts",
		triggers: [triggers.scheduled({ schedule: "*/5 * * * *" })],
		env: {
			AUTH0_DOMAIN: bindings.text(required("AUTH0_DOMAIN")),
			AUTH0_AUDIENCE: bindings.text(required("AUTH0_AUDIENCE")),
			TENANT_A_ORG_ID: bindings.text(required("TENANT_A_ORG_ID")),
			TENANT_B_ORG_ID: bindings.text(required("TENANT_B_ORG_ID")),
			TENANT_A_DB: bindings.d1({
				name: "tenant-a-local",
				id: "00000000-0000-4000-8000-000000000001",
			}),
			TENANT_B_DB: bindings.d1({
				name: "tenant-b-local",
				id: "00000000-0000-4000-8000-000000000002",
			}),
		},
	},
});
