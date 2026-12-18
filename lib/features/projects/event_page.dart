import 'package:jaspr/jaspr.dart';

import 'sections/event_hero.dart';
import 'sections/event_info.dart';
import 'sections/event_story.dart';
import 'sections/event_lineup.dart';
import 'sections/event_gallery.dart';
import 'sections/event_space.dart';
import 'sections/event_next.dart';

class EventPage extends StatelessComponent {
  const EventPage({super.key});
  @override
  Component build(BuildContext context) => Component.fragment([
    eventHero(),
    eventInfo(),
    eventStory(),
    eventLineup(),
    eventGallery(),
    eventSpace(),
    eventNext(),
  ]);
}
