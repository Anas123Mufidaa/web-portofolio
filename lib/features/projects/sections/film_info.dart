import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component filmInfo() => variants(
  mobile: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col pt-[12px] pr-[20px] pl-[20px]",
    [
      div(classes: "w-full flex gap-[16px] pt-[18px] pb-[18px]", [
        div(classes: "min-w-0 flex-1 flex flex-col gap-[6px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("CLIENT")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[19px] font-normal",
            [.text("Nada Senja Organizer")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[6px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("YEAR")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[19px] font-normal",
            [.text("2025")],
          ),
        ]),
      ]),
      div(classes: "bg-line w-full min-h-[1px]", []),
      div(classes: "w-full flex gap-[16px] pt-[18px] pb-[18px]", [
        div(classes: "min-w-0 flex-1 flex flex-col gap-[6px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("LOCATION")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[19px] font-normal",
            [.text("Yogyakarta")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[6px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("ROLE")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[19px] font-normal",
            [.text("Director, DOP, Editor")],
          ),
        ]),
      ]),
      div(classes: "bg-line w-full min-h-[1px]", []),
    ],
  ),
  desktop: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col pt-[64px] pr-[min(5.55556vw,80px)] pl-[min(5.55556vw,80px)]",
    [
      div(classes: "bg-line w-full min-h-[1px]", []),
      div(classes: "w-full flex pt-[32px] pb-[32px]", [
        div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("CLIENT")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[21px] font-normal",
            [.text("Nada Senja Organizer")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("YEAR")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[21px] font-normal",
            [.text("2025")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("LOCATION")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[21px] font-normal",
            [.text("Yogyakarta, Indonesia")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("ROLE")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[21px] font-normal",
            [.text("Director, DOP, Editor")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("CATEGORY")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[21px] font-normal",
            [.text("Aftermovie")],
          ),
        ]),
      ]),
      div(classes: "bg-line w-full min-h-[1px]", []),
    ],
  ),
);
