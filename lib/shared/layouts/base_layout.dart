import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'navbar.dart';
import 'footer.dart';

class BaseLayout extends StatelessComponent {
  const BaseLayout(this.child, {this.contact = false, super.key});
  final Component child;
  final bool contact;
  @override
  Component build(BuildContext context) => Component.fragment([
    const a(href: '#content', classes: 'sr-only focus:not-sr-only', [
      .text('Skip to content'),
    ]),
    const Navbar(),
    main_(id: 'content', [child]),
    Footer(compact: contact),
  ]);
}
