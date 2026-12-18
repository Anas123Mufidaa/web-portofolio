# Rendering strategy

Jaspr renders every route to HTML. The server composes navigation, footer, project cards, text and responsive sections. Layout variants with different content use media queries. This duplicates some HTML but avoids switching layouts after hydration. Card images use responsive srcset and native lazy loading.

Only ProjectFilter is annotated with @client. Its deferred JavaScript updates the pressed state. The browser entrypoint binds visibility to precomputed category membership on the rendered cards. A native dialog enhances gallery image links. Escape dismisses menus. Menus, the initial catalogue, links and photos work without JavaScript.

The design supplies no backend, film sources, CV, translations, additional gallery records or social URLs. Controls without destinations are disabled. The contact form is a local preview. No data is transmitted. Contact by email remains available.
