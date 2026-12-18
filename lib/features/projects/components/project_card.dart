import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../shared/components/app_button.dart';
import '../../../shared/components/app_icon.dart';
import '../../../shared/components/photo.dart';
import '../models/project.dart';

class ProjectCard extends StatelessComponent {
  const ProjectCard(this.project, {required this.events, super.key});
  final Project project;
  final bool events;

  Component copy(String text, String? short) => short == null
      ? Component.text(text)
      : Component.fragment([
          span(classes: 'wide:hidden whitespace-pre-wrap', [.text(short)]),
          span(classes: 'hidden wide:inline whitespace-pre-wrap', [
            .text(text),
          ]),
        ]);

  @override
  Component build(BuildContext context) {
    final film = project.isFilm;
    return article(
      classes: film
          ? 'project min-h-[520px] wide:min-h-[760px] gap-3 wide:gap-[18px]'
          : 'project min-h-[500px] wide:min-h-[720px] gap-2.5 wide:gap-4',
      [
        photo(project.image),
        const div(classes: 'shade', []),
        if (project.number case final number?)
          span(
            classes: 'absolute top-8 right-5 wide:right-[84px] wide:top-16 font-medium text-xs wide:text-sm tracking-label text-white/80',
            [.text(number)],
          ),
        span(
          classes: 'text-[10px]/[13px] wide:text-label text-white/80 font-medium tracking-label',
          [copy(project.category, project.mobileCategory)],
        ),
        h2(
          classes: film
              ? 'text-[28px]/[34px] wide:text-[min(3.33333vw,48px)]/[56px]'
              : events
              ? 'text-[36px]/[42px] wide:text-[64px]/[72px]'
              : 'text-[40px]/[46px] wide:text-[64px]/[72px]',
          [.text(project.title)],
        ),
        if (project.subtitle case final subtitle?)
          p(classes: 'font-light text-[15px]/[22px] wide:text-xl/[25px]', [
            copy(subtitle, project.mobileSubtitle),
          ]),
        p(
          classes: film
              ? 'text-[13px]/4 wide:text-[15px]/[19px] text-white/75'
              : 'text-xs/[15px] wide:text-[15px]/[19px] text-white/75',
          [copy(project.meta, project.mobileMeta)],
        ),
        div(classes: 'flex items-start gap-2 pt-2 wide:gap-3 wide:pt-3.5', [
          if (film)
            action(null, 'card-action bg-ink/70', [
              playIcon,
              const .text('PLAY VIDEO'),
            ]),
          action(project.path, 'card-action border border-white/60', [
            if (film)
              copy('VIEW PROJECT', 'VIEW')
            else
              const .text('VIEW GALLERY'),
            const span(classes: 'text-[11px]/[14px] wide:text-[13px]/4', [
              .text('→'),
            ]),
          ], label: 'View ${project.title}'),
        ]),
      ],
    );
  }
}
