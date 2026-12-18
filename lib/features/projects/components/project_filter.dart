import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

const filters = {
  'films': [
    'ALL',
    'AFTERMOVIE',
    'COMPANY PROFILE',
    'MUSIC VIDEO',
    'DOCUMENTARY',
    'SHORT FILM',
  ],
  'bands': ['ALL', 'CONCERT', 'TOUR', 'PHOTOSHOOT', 'PRESS PHOTO'],
  'events': ['ALL', 'MUSIC FESTIVAL', 'CONCERT', 'EXHIBITION', '2025', '2024'],
};

@client
class ProjectFilter extends StatefulComponent {
  const ProjectFilter({required this.kind, super.key});
  final String kind;
  @override
  State<ProjectFilter> createState() => _FilterState();
}

class _FilterState extends State<ProjectFilter> {
  String selected = 'ALL';
  @override
  Component build(BuildContext context) => div(
    classes: component.kind == 'films'
        ? 'filters wide:pt-12'
        : 'filters wide:pt-10',
    attributes: {'data-kind': component.kind},
    [
      for (final label in filters[component.kind]!)
        button(
          onClick: () => setState(() => selected = label),
          attributes: {
            'data-filter': label,
            'aria-pressed': label == selected ? 'true' : 'false',
          },
          [.text(label)],
        ),
    ],
  );
}
