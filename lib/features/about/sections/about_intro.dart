import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/photo.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component aboutIntro() => variants(
  mobile: section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[20px] pt-[48px] pr-[20px] pb-[64px] pl-[20px]",
    [
      const span(
        classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
        [.text("ABOUT")],
      ),
      const h1(
        classes: "text-ink w-fit max-w-full text-[52px]/[58px] font-light",
        [.text("Hi, I'm Faris.")],
      ),
      photo(
        "portrait",
        priority: true,
        alt: "Faris Anugrah with a camera",
        classes: "object-cover w-full min-w-0 h-[440px]",
      ),
      const p(
        classes:
            "text-ink w-full text-[22px]/[30px] font-light tracking-[-0.005em]",
        [
          .text(
            "A Yogyakarta-based filmmaker and photographer who loves loud stages, honest faces and the quiet seconds before the lights go down.",
          ),
        ],
      ),
      const p(classes: "text-copy w-full text-[15px]/[24px] font-normal", [
        .text(
          "For six years I've directed aftermovies, music videos and brand films, and photographed bands on tour and festivals across Indonesia.",
        ),
      ]),
      div(classes: "w-full flex gap-[8px] pt-[8px]", [
        action(
          null,
          "bg-ink min-w-0 flex-1 flex gap-[8px] justify-center pt-[16px] pb-[16px]",
          [
            const span(
              classes: "text-white text-[11px]/[14px] font-semibold tracking-[2.2px]",
              [.text("DOWNLOAD CV")],
            ),
          ],
        ),
        action(
          "/contact",
          "border border-ink min-w-0 flex-1 flex gap-[8px] justify-center pt-[16px] pb-[16px]",
          [
            const span(
              classes:
                  "text-ink text-[11px]/[14px] font-semibold tracking-[2.2px]",
              [.text("GET IN TOUCH")],
            ),
          ],
        ),
      ]),
    ],
  ),
  desktop: section(
    classes: "w-full mx-auto max-w-[1440px] flex gap-[96px] items-end pt-[100px] pr-[min(5.55556vw,80px)] pb-[140px] pl-[min(5.55556vw,80px)]",
    [
      div(classes: "min-w-0 flex-1 flex flex-col gap-[32px]", [
        const span(
          classes: "text-muted w-fit max-w-full text-[12px]/[15px] font-medium tracking-[2.4px]",
          [.text("ABOUT")],
        ),
        const h1(
          classes: "text-ink w-fit max-w-full text-[min(7.2222vw,104px)]/[112px] font-light",
          [.text("Hi, I'm Faris.")],
        ),
        const p(classes: "text-ink w-full text-[28px]/[40px] font-light", [
          .text(
            "A Yogyakarta-based filmmaker and photographer who loves loud stages, honest faces and the quiet seconds right before the lights go down.",
          ),
        ]),
        const p(classes: "text-copy w-full text-[17px]/[28px] font-normal", [
          .text(
            "For the past six years I've directed aftermovies, music videos and brand films, and photographed bands on tour and festivals across Indonesia. I work small and fast — usually as a one- or three-person crew — so I can stay close to the moment without getting in its way.",
          ),
        ]),
        div(classes: "w-fit max-w-full flex gap-[12px] pt-[8px]", [
          action(
            null,
            "bg-ink flex gap-[10px] pt-[18px] pr-[32px] pb-[18px] pl-[32px]",
            [
              const span(
                classes: "text-white text-[12px]/[15px] font-semibold tracking-[2.4px]",
                [.text("DOWNLOAD CV")],
              ),
              const span(classes: "text-white text-[13px]/[16px] font-medium", [
                .text("↓"),
              ]),
            ],
          ),
          action(
            "/contact",
            "border border-ink flex gap-[10px] pt-[18px] pr-[32px] pb-[18px] pl-[32px]",
            [
              const span(
                classes: "text-ink text-[12px]/[15px] font-semibold tracking-[2.4px]",
                [.text("GET IN TOUCH")],
              ),
              const span(classes: "text-ink text-[13px]/[16px] font-medium", [
                .text("→"),
              ]),
            ],
          ),
        ]),
      ]),
      photo(
        "portrait",
        priority: true,
        alt: "Faris Anugrah with a camera",
        classes:
            "object-cover w-full min-w-0 h-[700px] basis-[40.625%] shrink-0",
      ),
    ],
  ),
);
