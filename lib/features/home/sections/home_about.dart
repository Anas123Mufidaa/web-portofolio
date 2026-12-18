import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/photo.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component homeAbout() => variants(
  mobile: section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[20px] pr-[20px] pb-[80px] pl-[20px]",
    [
      photo(
        "portrait",
        alt: "Faris Anugrah with a camera",
        classes: "object-cover w-full min-w-0 h-[420px]",
      ),
      const span(
        classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px] whitespace-pre-wrap",
        [.text("03  —  ABOUT")],
      ),
      const p(classes: "text-ink w-full text-[24px]/[32px] font-light", [
        .text(
          "I'm Faris — a Yogyakarta-based filmmaker and photographer chasing the energy of live music.",
        ),
      ]),
      action(
        "/about",
        "text-ink w-fit max-w-full text-[11px]/[14px] font-semibold tracking-[2.2px] whitespace-pre-wrap",
        [const .text("MORE ABOUT ME  →")],
      ),
    ],
  ),
  desktop: section(
    classes: "w-full mx-auto max-w-[1440px] flex gap-[96px] items-center pr-[min(5.55556vw,80px)] pb-[140px] pl-[min(5.55556vw,80px)]",
    [
      photo(
        "portrait",
        alt: "Faris Anugrah with a camera",
        classes:
            "object-cover w-full min-w-0 h-[680px] basis-[43.75%] shrink-0",
      ),
      div(classes: "min-w-0 flex-1 flex flex-col gap-[28px]", [
        const span(
          classes: "text-muted w-fit max-w-full text-[12px]/[15px] font-medium tracking-[2.4px] whitespace-pre-wrap",
          [.text("03  —  ABOUT")],
        ),
        const p(classes: "text-ink w-full text-[36px]/[48px] font-light", [
          .text(
            "I'm Faris — a Yogyakarta-based filmmaker and photographer chasing the energy of live music and the quiet moments in between.",
          ),
        ]),
        const p(classes: "text-copy w-full text-[16px]/[26px] font-normal", [
          .text(
            "For the past 6 years I've filmed aftermovies, music videos and brand stories, and photographed bands on tour and festivals across Indonesia.",
          ),
        ]),
        action(
          "/about",
          "text-ink w-fit max-w-full text-[12px]/[15px] font-semibold tracking-[2.4px] whitespace-pre-wrap",
          [const .text("MORE ABOUT ME  →")],
        ),
      ]),
    ],
  ),
);
