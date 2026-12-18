import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../shared/components/app_button.dart';

Component field(String title, String hint, {bool message = false}) => label(
  classes: 'grid min-w-0 flex-1 gap-3 wide:gap-3.5 border-b border-[#cfcfcf] pb-3 wide:pb-3.5',
  [
    span(classes: 'form-label', [.text(title)]),
    if (message)
      textarea(
        placeholder: hint,
        classes: 'h-[104px] wide:h-[133px] resize-y w-full',
        [],
      )
    else
      input(
        type: title == 'EMAIL' ? InputType.email : InputType.text,
        classes: 'min-w-0 w-full',
        attributes: {'placeholder': hint},
      ),
  ],
);

Component projectForm(bool mobile) => form(
  classes: 'flex flex-col min-w-0 gap-8 px-5 pt-10 pb-12 bg-panel text-base/5 wide:text-[18px]/[23px] wide:gap-11 wide:p-[min(3.88889vw,56px)] wide:basis-[640px]',
  [
    const h2(classes: 'text-[26px]/[33px] wide:text-[32px]/10', [
      .text('Start a project'),
    ]),
    div(classes: 'flex flex-col wide:flex-row gap-8', [
      field('YOUR NAME', 'Jane Doe'),
      field('EMAIL', 'jane@email.com'),
    ]),
    fieldset([
      const legend(classes: 'form-label mb-3.5 wide:mb-4', [
        .text('PROJECT TYPE'),
      ]),
      div(classes: 'flex flex-wrap gap-2 wide:gap-2.5', [
        for (final type in [
          'Film & Video',
          'Band Photography',
          'Event Photography',
          'Other',
        ])
          label(
            classes: 'cursor-pointer rounded-pill px-4 py-2.5 wide:px-5 wide:py-3 text-sm/[18px] wide:text-[15px]/[19px] border border-[#cfcfcf] has-checked:bg-ink has-checked:text-white has-checked:border-transparent has-focus-visible:outline',
            [
              input(
                type: InputType.radio,
                name: 'type',
                attributes: {'value': type},
                classes: 'sr-only',
                checked: type == 'Film & Video',
              ),
              .text(type),
            ],
          ),
      ]),
    ]),
    if (mobile)
      field('DATE & LOCATION', 'dd/mm/yyyy — City, venue')
    else
      div(classes: 'flex gap-8', [
        field('EVENT / SHOOT DATE', 'dd / mm / yyyy'),
        field('LOCATION', 'City, venue'),
      ]),
    field(
      'TELL ME ABOUT YOUR PROJECT',
      mobile
          ? 'What are we making?'
          : 'What are we making, and what should it feel like?',
      message: true,
    ),
    div(classes: 'flex justify-between items-center gap-2', [
      if (!mobile)
        const span(classes: 'text-copy text-sm/[18px]', [
          .text('I usually reply within 24 hours.'),
        ]),
      const button(
        disabled: true,
        type: ButtonType.submit,
        attributes: unavailable,
        classes: 'bg-ink text-white eyebrow font-semibold w-full wide:w-fit wide:px-10 py-[18px] wide:leading-4 whitespace-nowrap',
        [.text('SEND MESSAGE  →')],
      ),
    ]),
  ],
);
