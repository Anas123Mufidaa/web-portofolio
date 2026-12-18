import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/app_button.dart';

const links = {
  '/': 'Home',
  '/about': 'About',
  '/film': 'Film & Video',
  '/band': 'Band',
  '/event': 'Event',
  '/contact': 'Contact',
};
const language = span(
  classes: 'flex items-center gap-1.5 rounded-pill border border-[#d9d9d9] px-3 py-1.5 text-[11px]/[14px] tracking-[1.5px] font-semibold',
  attributes: unavailable,
  [
    .text('EN'),
    span(classes: 'text-muted', [.text('/')]),
    span(classes: 'font-medium text-muted', [.text('ID')]),
  ],
);

class Navbar extends StatelessComponent {
  const Navbar({super.key});
  @override
  Component build(BuildContext context) =>
      header(classes: 'relative z-30 border-b border-line bg-white', [
        nav(
          classes: 'shell flex h-16 items-center justify-between wide:h-[88px] wide:text-label wide:font-medium wide:tracking-label',
          [
            div(
              classes:
                  'hidden wide:flex w-2/5 max-w-[480px] gap-[min(2.78vw,40px)]',
              [
                for (final path in links.keys.take(3))
                  a(href: path, [.text(links[path]!.toUpperCase())]),
              ],
            ),
            const a(
              href: '/',
              classes: 'whitespace-nowrap text-[15px] tracking-[3.5px] font-semibold wide:text-xl wide:tracking-[5px]',
              [.text('FARIS ANUGRAH')],
            ),
            div(
              classes: 'hidden wide:flex w-2/5 max-w-[480px] items-center justify-end gap-[min(2.78vw,40px)]',
              [
                details(classes: 'relative', [
                  const summary(classes: 'cursor-pointer whitespace-nowrap', [
                    .text('PHOTOGRAPHY ▾'),
                  ]),
                  div(
                    classes: 'absolute top-[42px] -left-4 w-[300px] bg-white p-2 shadow-menu tracking-normal',
                    [
                      for (final path in ['/band', '/event'])
                        a(
                          href: path,
                          classes: 'flex items-center justify-between p-4 hover:bg-panel',
                          [
                            div(classes: 'grid gap-1 text-[13px]/4', [
                              strong(
                                classes: 'font-semibold tracking-[2.4px]',
                                [.text(links[path]!.toUpperCase())],
                              ),
                              span(classes: 'font-normal text-copy', [
                                .text(
                                  path == '/band'
                                      ? "Bands I've worked with"
                                      : "Events I've documented",
                                ),
                              ]),
                            ]),
                            const .text('→'),
                          ],
                        ),
                    ],
                  ),
                ]),
                const a(href: '/contact', [.text('CONTACT')]),
                language,
              ],
            ),
            const div(classes: 'flex items-center gap-4.5 wide:hidden', [
              span(classes: 'text-[11px] font-semibold tracking-[1.5px]', [
                .text('EN'),
              ]),
              MobileMenu(),
            ]),
          ],
        ),
      ]);
}

class MobileMenu extends StatelessComponent {
  const MobileMenu({super.key});
  @override
  Component build(BuildContext context) => details(
    classes: 'mobile-menu group',
    [
      const summary(
        classes: 'relative z-10 grid h-11 w-8 cursor-pointer content-center justify-items-end gap-1.5',
        attributes: {'aria-label': 'Menu'},
        [
          span(classes: 'h-[1.5px] w-6 bg-ink group-open:hidden', []),
          span(classes: 'h-[1.5px] w-6 bg-ink group-open:hidden', []),
          span(classes: 'h-[1.5px] w-4 bg-ink group-open:hidden', []),
          span(
            classes: 'hidden text-xl font-light text-white group-open:block',
            [.text('✕')],
          ),
        ],
      ),
      div(
        classes: 'fixed inset-0 flex flex-col overflow-auto bg-ink px-gutter pb-9 text-white',
        [
          const a(
            href: '/',
            classes: 'flex min-h-16 items-center text-[15px] tracking-[3.5px] font-semibold',
            [.text('FARIS ANUGRAH')],
          ),
          div(
            classes: 'mt-8 mb-auto divide-y divide-[#2a2a2a] text-[34px]/[43px] font-light',
            [
              for (final item in [
                '/',
                '/about',
                '/film',
                '/band',
                '/contact',
              ].indexed)
                if (item.$2 == '/band')
                  details(open: true, [
                    const summary(classes: 'flex justify-between py-4', [
                      .text('Photography'),
                      span(classes: 'text-2xl', [.text('−')]),
                    ]),
                    for (final path in ['/band', '/event'])
                      a(
                        href: path,
                        classes: 'ml-5 mb-3 flex justify-between text-[22px]/7',
                        [.text(links[path]!), const .text(' →')],
                      ),
                  ])
                else
                  a(
                    href: item.$2,
                    classes: 'flex items-center justify-between py-4',
                    [
                      .text(links[item.$2]!),
                      span(
                        classes:
                            'text-[11px] font-medium tracking-[2px] text-muted',
                        [.text('0${item.$1 + 1}')],
                      ),
                    ],
                  ),
            ],
          ),
          const div(
            classes: 'mt-8 flex justify-between items-center text-[11px] tracking-label',
            [
              language,
              span(attributes: unavailable, [.text('IG  ·  YT  ·  VIMEO')]),
            ],
          ),
        ],
      ),
    ],
  );
}
