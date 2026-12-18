import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component homePhotoHeading() => variants(
  mobile: Component.fragment([
    section(
      classes:
          "w-full mx-auto max-w-[1440px] flex pt-[28px] pr-[20px] pl-[20px]",
      [
        action(
          "/film",
          "text-ink text-[11px]/[14px] font-semibold tracking-[2.2px] whitespace-pre-wrap",
          [const .text("VIEW ALL WORKS  →")],
        ),
      ],
    ),
    const section(
      classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[12px] pt-[80px] pr-[20px] pb-[28px] pl-[20px]",
      [
        span(
          classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px] whitespace-pre-wrap",
          [.text("02  —  PHOTOGRAPHY")],
        ),
        h2(classes: "text-ink w-fit max-w-full text-[36px]/[42px] font-light", [
          .text("Band & Event"),
        ]),
        p(classes: "text-copy w-full text-[15px]/[24px] font-normal", [
          .text(
            "Live music, backstage moments and the crowds that make every show unforgettable.",
          ),
        ]),
      ],
    ),
  ]),
  desktop: const section(
    classes: "w-full mx-auto max-w-[1440px] flex justify-between items-end pt-[140px] pr-[min(5.55556vw,80px)] pb-[56px] pl-[min(5.55556vw,80px)]",
    [
      div(classes: "flex flex-col gap-[16px]", [
        span(
          classes: "text-muted w-fit max-w-full text-[12px]/[15px] font-medium tracking-[2.4px] whitespace-pre-wrap",
          [.text("02  —  PHOTOGRAPHY")],
        ),
        h2(
          classes: "text-ink w-fit max-w-full text-[min(3.8889vw,56px)]/[64px] font-light",
          [.text("Band & Event")],
        ),
      ]),
      p(
        classes:
            "text-copy min-w-0 basis-[440px] text-[16px]/[26px] font-normal",
        [
          .text("Live music, backstage moments and the crowds that"),
          br(),
          .text("make every show unforgettable — captured on stills."),
        ],
      ),
    ],
  ),
);
