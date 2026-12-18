import 'package:jaspr/jaspr.dart';

import 'sections/about_intro.dart';
import 'sections/about_services.dart';
import 'sections/about_journey.dart';
import 'sections/about_gear.dart';
import 'sections/about_trusted.dart';

class AboutPage extends StatelessComponent {
  const AboutPage({super.key});
  @override
  Component build(BuildContext context) => Component.fragment([
    aboutIntro(),
    aboutServices(),
    aboutJourney(),
    aboutGear(),
    aboutTrusted(),
  ]);
}
