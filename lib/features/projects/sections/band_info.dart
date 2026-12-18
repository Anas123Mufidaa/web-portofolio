import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component bandInfo() => variants(
  mobile: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col pt-[8px] pr-[20px] pl-[20px]",
    [
      div(classes: "w-full flex gap-[16px] pt-[18px] pb-[18px]", [
        div(classes: "min-w-0 flex-1 flex flex-col gap-[6px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("WORK")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[19px] font-normal",
            [.text("Concert & Tour")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[6px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("DATE")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[19px] font-normal",
            [.text("Mar — May 2025")],
          ),
        ]),
      ]),
      div(classes: "bg-line w-full min-h-[1px]", []),
      div(classes: "w-full flex gap-[16px] pt-[18px] pb-[18px]", [
        div(classes: "min-w-0 flex-1 flex flex-col gap-[6px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("GENRE")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[19px] font-normal",
            [.text("Indie Pop")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[6px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("LISTEN")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[19px] font-normal whitespace-pre-wrap",
            [.text("IG ↗   Spotify ↗")],
          ),
        ]),
      ]),
      div(classes: "bg-line w-full min-h-[1px]", []),
    ],
  ),
  desktop: section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col pr-[min(5.55556vw,80px)] pl-[min(5.55556vw,80px)]",
    [
      div(classes: "w-full flex pt-[36px] pb-[36px]", [
        const div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("WORK")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[21px] font-normal",
            [.text("Concert & Tour")],
          ),
        ]),
        const div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("VENUE")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[21px] font-normal",
            [.text("8 cities across Java")],
          ),
        ]),
        const div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("DATE")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[21px] font-normal",
            [.text("Mar — May 2025")],
          ),
        ]),
        const div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("GENRE")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[21px] font-normal",
            [.text("Indie Pop")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          const span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("LISTEN")],
          ),
          action(
            null,
            "text-ink w-fit max-w-full text-[17px]/[21px] font-normal whitespace-pre-wrap",
            [const .text("Instagram ↗   Spotify ↗")],
          ),
        ]),
      ]),
      const div(classes: "bg-line w-full min-h-[1px]", []),
    ],
  ),
);
