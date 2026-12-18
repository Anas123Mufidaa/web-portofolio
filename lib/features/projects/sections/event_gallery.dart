import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/gallery_photo.dart';

import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component eventGallery() => variants(
  mobile: section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[16px] pr-[20px] pl-[20px]",
    [
      const span(
        classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px] whitespace-pre-wrap",
        [.text("GALLERY  —  120 PHOTOS")],
      ),
      div(classes: "w-full flex gap-[8px]", [
        div(classes: "min-w-0 flex-1 flex flex-col gap-[8px]", [
          galleryPhoto('cheering_fans', 'h-[220px]'),
          galleryPhoto('confetti', 'h-[160px]'),
          galleryPhoto('night_crowd', 'h-[200px]'),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[8px]", [
          galleryPhoto('sunset_stage', 'h-[160px]'),
          galleryPhoto('crowd_surfing', 'h-[240px]'),
          galleryPhoto('purple_stage', 'h-[180px]'),
        ]),
      ]),
      action(
        null,
        "border border-ink w-full flex justify-center pt-[16px] pb-[16px]",
        [
          const span(
            classes: "text-ink text-[11px]/[14px] font-semibold tracking-[2.2px] whitespace-pre-wrap",
            [.text("LOAD MORE PHOTOS  ↓")],
          ),
        ],
      ),
    ],
  ),
  desktop: section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[32px] pr-[min(5.55556vw,80px)] pl-[min(5.55556vw,80px)]",
    [
      div(classes: "w-full flex justify-between", [
        const span(
          classes: "text-muted text-[12px]/[15px] font-medium tracking-[2.4px] whitespace-pre-wrap",
          [.text("GALLERY  —  120 PHOTOS")],
        ),
        div(classes: "flex gap-[24px]", [
          const span(
            classes:
                "text-ink text-[11px]/[14px] font-semibold tracking-[2.2px]",
            [.text("ALL")],
          ),
          action(
            null,
            "text-[#b5b5b5] text-[11px]/[14px] font-medium tracking-[2.2px]",
            [const .text("DAY 1")],
          ),
          action(
            null,
            "text-[#b5b5b5] text-[11px]/[14px] font-medium tracking-[2.2px]",
            [const .text("DAY 2")],
          ),
          action(
            null,
            "text-[#b5b5b5] text-[11px]/[14px] font-medium tracking-[2.2px]",
            [const .text("DAY 3")],
          ),
          action(
            null,
            "text-[#b5b5b5] text-[11px]/[14px] font-medium tracking-[2.2px]",
            [const .text("BACKSTAGE")],
          ),
        ]),
      ]),
      div(classes: "w-full flex gap-[16px]", [
        div(classes: "min-w-0 flex-1 flex flex-col gap-[16px]", [
          galleryPhoto('festival_audience', 'h-[420px]'),
          galleryPhoto('cheering_fans', 'h-[520px]'),
          galleryPhoto('confetti', 'h-[360px]'),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[16px]", [
          galleryPhoto('sunset_stage', 'h-[520px]'),
          galleryPhoto('crowd_surfing', 'h-[380px]'),
          galleryPhoto('arena', 'h-[400px]'),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[16px]", [
          galleryPhoto('purple_stage', 'h-[400px]'),
          galleryPhoto('night_crowd', 'h-[460px]'),
          galleryPhoto('color_festival', 'h-[440px]'),
        ]),
      ]),
      div(classes: "w-full flex justify-center pt-[24px]", [
        action(
          null,
          "border border-ink flex gap-[10px] pt-[18px] pr-[40px] pb-[18px] pl-[40px]",
          [
            const span(
              classes:
                  "text-ink text-[12px]/[15px] font-semibold tracking-[2.4px]",
              [.text("LOAD MORE PHOTOS")],
            ),
            const span(classes: "text-ink text-[13px]/[16px] font-medium", [
              .text("↓"),
            ]),
          ],
        ),
      ]),
    ],
  ),
);
