const mode = process.argv[2];
if (mode !== 'plan' && mode !== 'apply') {
  throw new Error('Expected plan or apply');
}

const required = [
  'AUTH0_DOMAIN',
  'AUTH0_DEPLOY_CLIENT_ID',
  'AUTH0_DEPLOY_CLIENT_SECRET',
  'ANDROID_APPLICATION_ID',
  'IOS_BUNDLE_IDENTIFIER',
  'APPLE_TEAM_ID',
  'AUTH0_AUDIENCE',
] as const;
for (const name of required) {
  if (!process.env[name]?.trim()) {
    throw new Error(`${name} is missing from the selected fnox profiles`);
  }
}

const args = ['./node_modules/.bin/a0deploy', 'import', '--config_file=config.json', '--input_file=tenant.yaml', '--dry-run'];
if (mode === 'apply') args.push('--apply');
const { AUTH0_AUDIENCE: apiAudience, ...childEnvironment } = process.env;

const child = Bun.spawn(args, {
  cwd: import.meta.dir + '/..',
  env: {
    ...childEnvironment,
    AUTH0_CLIENT_ID: process.env.AUTH0_DEPLOY_CLIENT_ID!,
    AUTH0_CLIENT_SECRET: process.env.AUTH0_DEPLOY_CLIENT_SECRET!,
    AUTH0_ALLOW_DELETE: 'false',
    AUTH0_INCLUDED_ONLY: '["clients","resourceServers","organizations"]',
    AUTH0_KEYWORD_REPLACE_MAPPINGS: JSON.stringify({
      AUTH0_TENANT_DOMAIN: process.env.AUTH0_DOMAIN,
      ANDROID_APP_ID: process.env.ANDROID_APPLICATION_ID,
      IOS_BUNDLE_ID: process.env.IOS_BUNDLE_IDENTIFIER,
      APPLE_TEAM_ID: process.env.APPLE_TEAM_ID,
      AUTH0_API_AUDIENCE: apiAudience,
    }),
  },
  stdin: 'inherit',
  stdout: 'inherit',
  stderr: 'inherit',
});

process.exitCode = await child.exited;
