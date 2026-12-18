import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'navbar.dart';
import '../components/app_button.dart';

const contacts = {
  'EMAIL': 'hello@farisanugrah.com',
  'WHATSAPP': '+62 812 0000 0000',
  'FOLLOW': 'Instagram  ·  YouTube  ·  Vimeo',
};

class Footer extends StatelessComponent {
  const Footer({required this.compact, super.key});
  final bool compact;
  @override
  Component build(
    BuildContext context,
  ) => footer(classes: 'bg-ink text-white', [
    div(
      classes: compact
          ? 'shell pt-10 pb-8 wide:pb-10'
          : 'shell pt-[72px] pb-8 wide:pt-[120px] wide:pb-10',
      [
        div(
          classes: compact ? 'mb-12 wide:hidden' : 'flex flex-col gap-12 wide:flex-row justify-between wide:gap-8 mb-12 wide:mb-20',
          [
            if (!compact)
              const div(classes: 'flex flex-col items-start gap-6 wide:gap-8', [
                span(classes: 'eyebrow text-muted', [.text('GET IN TOUCH')]),
                h2(
                  classes: 'font-light text-[clamp(32px,9.6vw,36px)]/[46px] wide:text-[min(5vw,72px)]/[80px]',
                  [.text("Let's make"), br(), .text("something together.")],
                ),
                a(
                  href: '/contact',
                  classes: 'bg-white text-ink eyebrow leading-[15px] wide:leading-4 font-semibold py-4 px-7 wide:py-[18px] wide:px-8',
                  [.text('START A PROJECT   →')],
                ),
              ]),
            div(classes: 'grid gap-6 wide:gap-8 wide:w-[min(25vw,360px)]', [
              for (final pair in contacts.entries)
                div(
                  classes: 'grid gap-1.5 wide:gap-2 text-base/5 wide:text-[18px]/[23px]',
                  [
                    span(
                      classes: 'text-[10px]/[13px] wide:text-[11px]/[14px] tracking-label text-muted font-medium',
                      [.text(pair.key)],
                    ),
                    if (pair.key == 'EMAIL')
                      a(href: 'mailto:${pair.value}', [.text(pair.value)])
                    else
                      span(attributes: unavailable, [.text(pair.value)]),
                  ],
                ),
            ]),
          ],
        ),
        if (!compact)
          const div(classes: 'h-px bg-[#2a2a2a] mb-12 wide:mb-20', []),
        div(
          classes: 'flex justify-between items-center text-xs/[15px] wide:text-sm/[18px]',
          [
            const a(href: '/', classes: 'font-semibold tracking-[0.25em]', [
              .text('FARIS ANUGRAH'),
            ]),
            nav(
              classes: 'hidden wide:flex gap-8 text-[11px]/[14px] tracking-label text-[#b5b5b5]',
              [
                for (final link in links.entries)
                  a(href: link.key, [.text(link.value.toUpperCase())]),
              ],
            ),
            const span(classes: 'text-muted wide:text-[13px]', [
              .text('© 2026'),
              span(classes: 'hidden wide:inline', [.text(' Faris Anugrah')]),
            ]),
          ],
        ),
      ],
    ),
  ]);
}
