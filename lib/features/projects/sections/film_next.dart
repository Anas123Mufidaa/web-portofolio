import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/photo.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component filmNext() => variants(
  mobile: section(
    classes: "w-full flex flex-col justify-end pr-[20px] pb-[32px] pl-[20px] relative isolate min-h-[420px] bg-ink",
    [
      photo("clapperboard"),
      const div(classes: 'shade', []),
      div(classes: "w-full flex flex-col gap-[12px]", [
        action(
          null,
          "text-white w-fit max-w-full text-[10px]/[13px] font-semibold tracking-[2px] whitespace-pre-wrap",
          [const .text("NEXT PROJECT  →")],
        ),
        const span(
          classes: "text-white w-full text-[28px]/[34px] font-normal",
          [.text("Kopi Lereng Merapi — From Bean to Cup")],
        ),
      ]),
    ],
  ),
  desktop: section(
    classes: "w-full flex flex-col justify-end pr-[min(5.55556vw,80px)] pb-[80px] pl-[min(5.55556vw,80px)] relative isolate min-h-[640px] bg-ink",
    [
      photo("clapperboard"),
      const div(classes: 'shade', []),
      div(classes: "w-fit max-w-full flex flex-col gap-[18px]", [
        action(
          null,
          "text-white w-fit max-w-full text-[12px]/[15px] font-semibold tracking-[2.4px] whitespace-pre-wrap",
          [const .text("NEXT PROJECT  →")],
        ),
        const h2(
          classes: "text-white w-fit max-w-full text-[min(3.3333vw,48px)]/[56px] font-normal",
          [.text("Kopi Lereng Merapi — From Bean to Cup")],
        ),
        const span(
          classes: "text-white/80 w-fit max-w-full text-[15px]/[19px] font-normal whitespace-pre-wrap",
          [.text("Company Profile  ·  Sleman, Indonesia  ·  2025")],
        ),
      ]),
    ],
  ),
);
