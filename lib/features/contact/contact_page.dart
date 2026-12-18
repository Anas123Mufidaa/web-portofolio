import 'package:jaspr/jaspr.dart';

import 'sections/contact_contact.dart';

class ContactPage extends StatelessComponent {
  const ContactPage({super.key});
  @override
  Component build(BuildContext context) =>
      Component.fragment([contactContact()]);
}
