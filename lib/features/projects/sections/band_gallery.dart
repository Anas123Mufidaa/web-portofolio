import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/gallery_photo.dart';

import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component bandGallery() => variants(
  mobile: section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[16px] pr-[20px] pl-[20px]",
    [
      const span(
        classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px] whitespace-pre-wrap",
        [.text("GALLERY  —  64 PHOTOS")],
      ),
      div(classes: "w-full flex gap-[8px]", [
        div(classes: "min-w-0 flex-1 flex flex-col gap-[8px]", [
          galleryPhoto('drummer', 'h-[220px]'),
          galleryPhoto('bass_player', 'h-[160px]'),
          galleryPhoto('band_silhouettes', 'h-[200px]'),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[8px]", [
          galleryPhoto('arena', 'h-[160px]'),
          galleryPhoto('fan_at_sunset', 'h-[240px]'),
          galleryPhoto('blue_stage', 'h-[180px]'),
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
      const div(classes: "w-full flex justify-between", [
        span(
          classes: "text-muted text-[12px]/[15px] font-medium tracking-[2.4px] whitespace-pre-wrap",
          [.text("GALLERY  —  64 PHOTOS")],
        ),
        span(
          classes:
              "text-[#b5b5b5] text-[11px]/[14px] font-medium tracking-[2.2px]",
          [.text("CLICK A PHOTO TO VIEW FULLSCREEN")],
        ),
      ]),
      div(classes: "w-full flex gap-[16px]", [
        div(classes: "min-w-0 flex-1 flex flex-col gap-[16px]", [
          galleryPhoto('drummer', 'h-[520px]'),
          galleryPhoto('bass_player', 'h-[360px]'),
          galleryPhoto('band_silhouettes', 'h-[420px]'),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[16px]", [
          galleryPhoto('arena', 'h-[380px]'),
          galleryPhoto('fan_at_sunset', 'h-[520px]'),
          galleryPhoto('orchestra', 'h-[400px]'),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[16px]", [
          galleryPhoto('blue_stage', 'h-[460px]'),
          galleryPhoto('guitarist', 'h-[400px]'),
          galleryPhoto('red_concert', 'h-[440px]'),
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
