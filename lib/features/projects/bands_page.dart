import 'components/project_filter.dart';

import 'package:jaspr/jaspr.dart';

import 'sections/bands_heading.dart';
import 'projects_section.dart';
import 'data/projects_data.dart';
import 'sections/bands_more.dart';

class BandsPage extends StatelessComponent {
  const BandsPage({super.key});
  @override
  Component build(BuildContext context) => Component.fragment([
    bandsHeading(),
    const ProjectFilter(kind: "bands"),
    const ProjectsSection(bands),
    bandsMore(),
  ]);
}
