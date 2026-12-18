import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/photo.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component eventNext() => variants(
  mobile: section(
    classes: "w-full flex flex-col justify-end pr-[20px] pb-[32px] pl-[20px] relative isolate min-h-[420px] bg-ink",
    [
      photo("color_festival"),
      const div(classes: 'shade', []),
      div(classes: "w-full flex flex-col gap-[12px]", [
        action(
          null,
          "text-white w-fit max-w-full text-[10px]/[13px] font-semibold tracking-[2px] whitespace-pre-wrap",
          [const .text("NEXT EVENT  →")],
        ),
        const h2(classes: "text-white w-full text-[36px]/[42px] font-normal", [
          .text("Jogja Sound Fest 2025"),
        ]),
      ]),
    ],
  ),
  desktop: section(
    classes: "w-full flex flex-col justify-end pr-[min(5.55556vw,80px)] pb-[80px] pl-[min(5.55556vw,80px)] relative isolate min-h-[600px] bg-ink",
    [
      photo("color_festival"),
      const div(classes: 'shade', []),
      div(classes: "w-fit max-w-full flex flex-col gap-[18px]", [
        action(
          null,
          "text-white w-fit max-w-full text-[12px]/[15px] font-semibold tracking-[2.4px] whitespace-pre-wrap",
          [const .text("NEXT EVENT  →")],
        ),
        const h2(
          classes: "text-white w-fit max-w-full text-[min(4.4444vw,64px)]/[72px] font-normal",
          [.text("Jogja Sound Fest 2025")],
        ),
        const span(
          classes: "text-white/80 w-fit max-w-full text-[15px]/[19px] font-normal whitespace-pre-wrap",
          [.text("Music Festival  ·  Yogyakarta, Indonesia  ·  Jun 2025")],
        ),
      ]),
    ],
  ),
);
