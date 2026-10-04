// This Worker deliberately exposes no data route before Auth0 verification is integrated.
export default {
  fetch(): Response {
    return new Response("Not Found", { status: 404 });
  },
} satisfies ExportedHandler;
