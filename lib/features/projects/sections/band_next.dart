import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/photo.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component bandNext() => variants(
  mobile: section(
    classes: "w-full flex flex-col justify-end pr-[20px] pb-[32px] pl-[20px] relative isolate min-h-[420px] bg-ink",
    [
      photo("blue_stage"),
      const div(classes: 'shade', []),
      div(classes: "w-full flex flex-col gap-[12px]", [
        action(
          null,
          "text-white w-fit max-w-full text-[10px]/[13px] font-semibold tracking-[2px] whitespace-pre-wrap",
          [const .text("NEXT BAND  →")],
        ),
        const h2(
          classes: "text-white w-fit max-w-full text-[36px]/[42px] font-normal",
          [.text("The Senandika")],
        ),
      ]),
    ],
  ),
  desktop: section(
    classes: "w-full flex flex-col justify-end pr-[min(5.55556vw,80px)] pb-[80px] pl-[min(5.55556vw,80px)] relative isolate min-h-[600px] bg-ink",
    [
      photo("blue_stage"),
      const div(classes: 'shade', []),
      div(classes: "w-fit max-w-full flex flex-col gap-[18px]", [
        action(
          null,
          "text-white w-fit max-w-full text-[12px]/[15px] font-semibold tracking-[2.4px] whitespace-pre-wrap",
          [const .text("NEXT BAND  →")],
        ),
        const h2(
          classes: "text-white w-fit max-w-full text-[min(4.4444vw,64px)]/[72px] font-normal",
          [.text("The Senandika")],
        ),
        const span(
          classes: "text-white/80 w-fit max-w-full text-[15px]/[19px] font-normal whitespace-pre-wrap",
          [.text("Concert  ·  Jakarta, Indonesia  ·  2025")],
        ),
      ]),
    ],
  ),
);
