# Portfolio architecture

The Dart package targets Dart 3.13 and Jaspr 0.23.5. The optional local FVM installation supplies Dart. No Flutter framework or Flutter runtime is used. The server document owns site defaults and the client starts ClientApp. Jaspr Builder owns the options files.

The Destination enum holds public paths and titles. appRouter accepts a page factory from App to keep core independent of the UI. Home, Projects, About and Contact own page-specific content. Shared layouts and controls receive parameters from these features. Cross-feature composition belongs in App.

## Code map

- lib/main.server.dart resolves route metadata, the optional production origin and the font preload. lib/main.client.dart starts hydration and keyboard and gallery enhancements.
- lib/core/router/app_router.dart defines the route enum, titles, descriptions and social images. The page factory in lib/app.dart is exhaustive.
- lib/shared/layouts owns header, footer and main landmarks. The component helpers handle image sources, unavailable actions and responsive frame variants.
- lib/features/projects/data/projects_data.dart supplies immutable projects to the home selection and the three catalogues. A missing path produces a disabled control. The home page reuses the project list.
- lib/features/contact/project_form.dart renders native fields matching the two layouts. Form submission is disabled pending a destination.
- tool/finalize.dart checks static output and generates the sitemap. tool/prepare_vercel.dart copies public deliverables into a separate static package.

## References

[Jaspr documentation](https://docs.jaspr.site/), [Effective Dart](https://dart.dev/effective-dart), [Tailwind source detection](https://tailwindcss.com/docs/detecting-classes-in-source-files).
