import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component eventsMore() => variants(
  mobile: section(
    classes: "w-full mx-auto max-w-[1440px] flex justify-center pt-[40px] pr-[20px] pb-[72px] pl-[20px]",
    [
      action(
        null,
        "border border-ink min-w-0 flex-1 flex gap-[8px] justify-center pt-[16px] pb-[16px]",
        [
          const span(
            classes: "text-ink text-[11px]/[14px] font-semibold tracking-[2.2px] whitespace-pre-wrap",
            [.text("LOAD MORE EVENTS  ↓")],
          ),
        ],
      ),
    ],
  ),
  desktop: section(
    classes: "w-full mx-auto max-w-[1440px] flex justify-center pt-[80px] pr-[min(5.55556vw,80px)] pb-[140px] pl-[min(5.55556vw,80px)]",
    [
      action(
        null,
        "border border-ink flex gap-[10px] pt-[18px] pr-[40px] pb-[18px] pl-[40px]",
        [
          const span(
            classes:
                "text-ink text-[12px]/[15px] font-semibold tracking-[2.4px]",
            [.text("LOAD MORE EVENTS")],
          ),
          const span(classes: "text-ink text-[13px]/[16px] font-medium", [
            .text("↓"),
          ]),
        ],
      ),
    ],
  ),
);
