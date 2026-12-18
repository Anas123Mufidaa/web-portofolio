import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component aboutGear() => variants(
  mobile: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[20px] pr-[20px] pb-[64px] pl-[20px]",
    [
      span(
        classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
        [.text("GEAR")],
      ),
      div(classes: "w-full grid grid-cols-2 gap-x-5 gap-y-6", [
        div(classes: "min-w-0 basis-[157px] flex flex-col gap-[8px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("CAMERA")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[24px] font-normal whitespace-pre-wrap",
            [.text("Sony FX3"), br(), .text("Sony A7 IV")],
          ),
        ]),
        div(classes: "min-w-0 basis-[157px] flex flex-col gap-[8px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("LENSES")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[24px] font-normal whitespace-pre-wrap",
            [
              .text("24–70mm f/2.8"),
              br(),
              .text("35mm f/1.4"),
              br(),
              .text("85mm f/1.8"),
            ],
          ),
        ]),
        div(classes: "min-w-0 basis-[157px] flex flex-col gap-[8px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("AERIAL")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[24px] font-normal whitespace-pre-wrap",
            [.text("DJI Mini 4 Pro"), br(), .text("DJI RS 3")],
          ),
        ]),
        div(classes: "min-w-0 basis-[157px] flex flex-col gap-[8px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("POST")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[24px] font-normal whitespace-pre-wrap",
            [.text("DaVinci Resolve"), br(), .text("Lightroom")],
          ),
        ]),
      ]),
    ],
  ),
  desktop: const section(
    classes: "w-full mx-auto max-w-[1440px] flex gap-[80px] pr-[min(5.55556vw,80px)] pb-[140px] pl-[min(5.55556vw,80px)]",
    [
      span(
        classes: "text-muted min-w-0 basis-[400px] text-[12px]/[15px] font-medium tracking-[2.4px]",
        [.text("GEAR")],
      ),
      div(classes: "min-w-0 flex-1 flex gap-[40px]", [
        div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("CAMERA")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[28px] font-normal whitespace-pre-wrap",
            [.text("Sony FX3"), br(), .text("Sony A7 IV")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("LENSES")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[28px] font-normal whitespace-pre-wrap",
            [
              .text("24–70mm f/2.8"),
              br(),
              .text("35mm f/1.4"),
              br(),
              .text("85mm f/1.8"),
            ],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("AERIAL")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[28px] font-normal whitespace-pre-wrap",
            [.text("DJI Mini 4 Pro"), br(), .text("DJI RS 3 Gimbal")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("POST")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[28px] font-normal whitespace-pre-wrap",
            [.text("DaVinci Resolve"), br(), .text("Lightroom Classic")],
          ),
        ]),
      ]),
    ],
  ),
);
