import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component filmStory() => variants(
  mobile: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[16px] pt-[48px] pr-[20px] pb-[48px] pl-[20px]",
    [
      span(
        classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
        [.text("THE STORY")],
      ),
      p(classes: "text-ink w-full text-[22px]/[30px] font-light", [
        .text(
          "Three days, two stages and twenty thousand people singing along as the sun went down over the south coast.",
        ),
      ]),
      p(classes: "text-copy w-full text-[15px]/[24px] font-normal", [
        .text(
          "We shot with a three-person crew — two handheld cameras and a drone — following the artists from soundcheck to encore.",
        ),
      ]),
    ],
  ),
  desktop: const section(
    classes: "w-full mx-auto max-w-[1440px] flex gap-[80px] pt-[96px] pr-[min(5.55556vw,80px)] pb-[96px] pl-[min(5.55556vw,80px)]",
    [
      span(
        classes: "text-muted min-w-0 basis-[400px] text-[12px]/[15px] font-medium tracking-[2.4px]",
        [.text("THE STORY")],
      ),
      div(classes: "min-w-0 flex-1 flex flex-col gap-[24px]", [
        p(classes: "text-ink w-full text-[28px]/[40px] font-light", [
          .text(
            "Three days, two stages and twenty thousand people singing along as the sun went down over the south coast.",
          ),
        ]),
        p(classes: "text-copy w-full text-[17px]/[28px] font-normal", [
          .text(
            "The brief was simple: make people who were there feel it again, and make people who weren't wish they had been. We shot with a three-person crew — two handheld cameras and a drone — following the artists from soundcheck to encore, then cut the story around the golden hour that gives the festival its name.",
          ),
        ]),
      ]),
    ],
  ),
);
