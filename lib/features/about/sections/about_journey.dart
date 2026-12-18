import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component aboutJourney() => variants(
  mobile: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[8px] pr-[20px] pb-[64px] pl-[20px]",
    [
      span(
        classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
        [.text("JOURNEY")],
      ),
      div(classes: "w-full flex flex-col gap-[6px] pt-[16px] pb-[16px]", [
        span(
          classes: "text-muted w-fit max-w-full text-[14px]/[18px] font-normal",
          [.text("2025")],
        ),
        span(classes: "text-ink w-full text-[17px]/[24px] font-normal", [
          .text("Tour photographer for Arunika's “Pulang” Tour"),
        ]),
      ]),
      div(classes: "bg-line w-full min-h-[1px]", []),
      div(classes: "w-full flex flex-col gap-[6px] pt-[16px] pb-[16px]", [
        span(
          classes: "text-muted w-fit max-w-full text-[14px]/[18px] font-normal",
          [.text("2024")],
        ),
        span(classes: "text-ink w-full text-[17px]/[24px] font-normal", [
          .text("Official photographer for 6 music festivals"),
        ]),
      ]),
      div(classes: "bg-line w-full min-h-[1px]", []),
      div(classes: "w-full flex flex-col gap-[6px] pt-[16px] pb-[16px]", [
        span(
          classes: "text-muted w-fit max-w-full text-[14px]/[18px] font-normal",
          [.text("2022")],
        ),
        span(classes: "text-ink w-full text-[17px]/[24px] font-normal", [
          .text("Went full-time freelance"),
        ]),
      ]),
      div(classes: "bg-line w-full min-h-[1px]", []),
      div(classes: "w-full flex flex-col gap-[6px] pt-[16px] pb-[16px]", [
        span(
          classes: "text-muted w-fit max-w-full text-[14px]/[18px] font-normal",
          [.text("2020")],
        ),
        span(classes: "text-ink w-full text-[17px]/[24px] font-normal", [
          .text("First aftermovie for a local festival in Yogyakarta"),
        ]),
      ]),
    ],
  ),
  desktop: const section(
    classes: "w-full mx-auto max-w-[1440px] flex gap-[80px] pr-[min(5.55556vw,80px)] pb-[120px] pl-[min(5.55556vw,80px)]",
    [
      span(
        classes: "text-muted min-w-0 basis-[400px] text-[12px]/[15px] font-medium tracking-[2.4px]",
        [.text("JOURNEY")],
      ),
      div(classes: "min-w-0 flex-1 flex flex-col", [
        div(classes: "w-full flex gap-[40px] pt-[28px] pb-[28px]", [
          span(
            classes: "text-muted min-w-0 basis-[120px] text-[20px]/[25px] font-light",
            [.text("2025")],
          ),
          p(classes: "text-ink min-w-0 flex-1 text-[20px]/[25px] font-normal", [
            .text(
              "Tour photographer for Arunika's “Pulang” Tour — 8 cities across Java",
            ),
          ]),
        ]),
        div(classes: "bg-line w-full min-h-[1px]", []),
        div(classes: "w-full flex gap-[40px] pt-[28px] pb-[28px]", [
          span(
            classes: "text-muted min-w-0 basis-[120px] text-[20px]/[25px] font-light",
            [.text("2024")],
          ),
          p(classes: "text-ink min-w-0 flex-1 text-[20px]/[25px] font-normal", [
            .text(
              "Official photographer for 6 music festivals; first documentary “Tanah Para Dewa”",
            ),
          ]),
        ]),
        div(classes: "bg-line w-full min-h-[1px]", []),
        div(classes: "w-full flex gap-[40px] pt-[28px] pb-[28px]", [
          span(
            classes: "text-muted min-w-0 basis-[120px] text-[20px]/[25px] font-light",
            [.text("2022")],
          ),
          span(
            classes: "text-ink min-w-0 flex-1 text-[20px]/[25px] font-normal",
            [.text("Went full-time freelance — music videos and brand films")],
          ),
        ]),
        div(classes: "bg-line w-full min-h-[1px]", []),
        div(classes: "w-full flex gap-[40px] pt-[28px] pb-[28px]", [
          span(
            classes: "text-muted min-w-0 basis-[120px] text-[20px]/[25px] font-light",
            [.text("2020")],
          ),
          span(
            classes: "text-ink min-w-0 flex-1 text-[20px]/[25px] font-normal",
            [
              .text(
                "First aftermovie for a local music festival in Yogyakarta",
              ),
            ],
          ),
        ]),
      ]),
    ],
  ),
);
