import 'package:jaspr/jaspr.dart';

import 'sections/band_hero.dart';
import 'sections/band_info.dart';
import 'sections/band_story.dart';
import 'sections/band_gallery.dart';
import 'sections/band_testimonial.dart';
import 'sections/band_next.dart';

class BandPage extends StatelessComponent {
  const BandPage({super.key});
  @override
  Component build(BuildContext context) => Component.fragment([
    bandHero(),
    bandInfo(),
    bandStory(),
    bandGallery(),
    bandTestimonial(),
    bandNext(),
  ]);
}
