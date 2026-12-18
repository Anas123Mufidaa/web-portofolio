import 'components/project_filter.dart';

import 'package:jaspr/jaspr.dart';

import 'sections/events_heading.dart';
import 'projects_section.dart';
import 'data/projects_data.dart';
import 'sections/events_more.dart';

class EventsPage extends StatelessComponent {
  const EventsPage({super.key});
  @override
  Component build(BuildContext context) => Component.fragment([
    eventsHeading(),
    const ProjectFilter(kind: "events"),
    const ProjectsSection(events, isEvent: true),
    eventsMore(),
  ]);
}
