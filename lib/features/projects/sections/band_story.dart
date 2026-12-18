import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component bandStory() => variants(
  mobile: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[14px] pt-[40px] pr-[20px] pb-[40px] pl-[20px]",
    [
      span(
        classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
        [.text("ABOUT THE SHOW")],
      ),
      p(classes: "text-ink w-full text-[22px]/[30px] font-light", [
        .text(
          "Eight cities in nine weeks — I joined Arunika on the road as their tour photographer.",
        ),
      ]),
    ],
  ),
  desktop: const section(
    classes: "w-full mx-auto max-w-[1440px] flex gap-[80px] pt-[96px] pr-[min(5.55556vw,80px)] pb-[96px] pl-[min(5.55556vw,80px)]",
    [
      span(
        classes: "text-muted min-w-0 basis-[400px] text-[12px]/[15px] font-medium tracking-[2.4px]",
        [.text("ABOUT THE SHOW")],
      ),
      div(classes: "min-w-0 flex-1 flex flex-col gap-[24px]", [
        p(classes: "text-ink w-full text-[28px]/[40px] font-light", [
          .text(
            "Eight cities in nine weeks — I joined Arunika on the road as their tour photographer, from soundcheck to the last encore.",
          ),
        ]),
        p(classes: "text-copy w-full text-[17px]/[28px] font-normal", [
          .text(
            "Every night delivered a same-night selection for the band's socials, plus a full edited set for press and the tour recap book.",
          ),
        ]),
      ]),
    ],
  ),
);
