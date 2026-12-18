import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/photo.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component homeCards() => variants(
  mobile: section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[12px] pr-[20px] pl-[20px]",
    [
      action(
        "/band",
        "w-full flex flex-col gap-[10px] justify-end pt-[24px] pr-[24px] pb-[24px] pl-[24px] relative isolate min-h-[400px] bg-ink",
        [
          photo("drummer"),
          const div(classes: 'shade', []),
          const span(
            classes: "text-white/80 w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("12 BANDS")],
          ),
          const h2(
            classes:
                "text-white w-fit max-w-full text-[44px]/[50px] font-light",
            [.text("Band")],
          ),
          const span(
            classes: "text-white w-fit max-w-full text-[11px]/[14px] font-semibold tracking-[2.2px] whitespace-pre-wrap",
            [.text("EXPLORE BANDS  →")],
          ),
        ],
      ),
      action(
        "/event",
        "w-full flex flex-col gap-[10px] justify-end pt-[24px] pr-[24px] pb-[24px] pl-[24px] relative isolate min-h-[400px] bg-ink",
        [
          photo("cheering_fans"),
          const div(classes: 'shade', []),
          const span(
            classes: "text-white/80 w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("20 EVENTS")],
          ),
          const h2(
            classes:
                "text-white w-fit max-w-full text-[44px]/[50px] font-light",
            [.text("Event")],
          ),
          const span(
            classes: "text-white w-fit max-w-full text-[11px]/[14px] font-semibold tracking-[2.2px] whitespace-pre-wrap",
            [.text("EXPLORE EVENTS  →")],
          ),
        ],
      ),
    ],
  ),
  desktop: section(
    classes: "w-full mx-auto max-w-[1440px] flex gap-[24px] pr-[min(5.55556vw,80px)] pl-[min(5.55556vw,80px)]",
    [
      action(
        "/band",
        "min-w-0 flex-1 flex flex-col gap-[14px] justify-end pt-[48px] pr-[48px] pb-[48px] pl-[48px] relative isolate min-h-[680px] bg-ink",
        [
          photo("drummer"),
          const div(classes: 'shade', []),
          const span(
            classes: "text-white/80 w-fit max-w-full text-[12px]/[15px] font-medium tracking-[2.4px] whitespace-pre-wrap",
            [.text("12 BANDS  ·  CONCERT, TOUR, PHOTOSHOOT")],
          ),
          const h2(
            classes: "text-white w-fit max-w-full text-[min(4.4444vw,64px)]/[72px] font-light",
            [.text("Band")],
          ),
          const span(
            classes: "text-white w-fit max-w-full text-[12px]/[15px] font-semibold tracking-[2.4px] whitespace-pre-wrap",
            [.text("EXPLORE BANDS  →")],
          ),
        ],
      ),
      action(
        "/event",
        "min-w-0 flex-1 flex flex-col gap-[14px] justify-end pt-[48px] pr-[48px] pb-[48px] pl-[48px] relative isolate min-h-[680px] bg-ink",
        [
          photo("cheering_fans"),
          const div(classes: 'shade', []),
          const span(
            classes: "text-white/80 w-fit max-w-full text-[12px]/[15px] font-medium tracking-[2.4px] whitespace-pre-wrap",
            [.text("20 EVENTS  ·  FESTIVAL, CONCERT, EXHIBITION")],
          ),
          const h2(
            classes: "text-white w-fit max-w-full text-[min(4.4444vw,64px)]/[72px] font-light",
            [.text("Event")],
          ),
          const span(
            classes: "text-white w-fit max-w-full text-[12px]/[15px] font-semibold tracking-[2.4px] whitespace-pre-wrap",
            [.text("EXPLORE EVENTS  →")],
          ),
        ],
      ),
    ],
  ),
);
