import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/gallery_photo.dart';

import 'package:web_portfolio/shared/components/variants.dart';

Component filmStills() => variants(
  mobile: section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[12px] pr-[20px] pl-[20px]",
    [
      const span(
        classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
        [.text("STILLS")],
      ),
      galleryPhoto('night_crowd', 'h-[220px]'),
      div(classes: "w-full flex gap-[12px]", [
        galleryPhoto('purple_stage', 'h-[160px]'),
        galleryPhoto('crowd_surfing', 'h-[160px]'),
      ]),
      galleryPhoto('festival_audience', 'h-[220px]'),
    ],
  ),
  desktop: section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[24px] pr-[min(5.55556vw,80px)] pl-[min(5.55556vw,80px)]",
    [
      const span(
        classes: "text-muted w-fit max-w-full text-[12px]/[15px] font-medium tracking-[2.4px]",
        [.text("STILLS")],
      ),
      div(classes: "w-full flex gap-[24px]", [
        galleryPhoto('night_crowd', 'h-[440px]'),
        galleryPhoto('festival_audience', 'h-[440px]'),
      ]),
      div(classes: "w-full flex gap-[24px]", [
        galleryPhoto('purple_stage', 'h-[300px]'),
        galleryPhoto('crowd_surfing', 'h-[300px]'),
        galleryPhoto('confetti', 'h-[300px]'),
      ]),
    ],
  ),
);
