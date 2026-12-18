import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component eventInfo() => variants(
  mobile: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col pt-[8px] pr-[20px] pl-[20px]",
    [
      div(classes: "w-full flex gap-[16px] pt-[18px] pb-[18px]", [
        div(classes: "min-w-0 flex-1 flex flex-col gap-[6px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("ORGANIZER")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[19px] font-normal",
            [.text("Nada Senja Org.")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[6px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("DATE")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[19px] font-normal",
            [.text("15 — 17 Aug 2025")],
          ),
        ]),
      ]),
      div(classes: "bg-line w-full min-h-[1px]", []),
      div(classes: "w-full flex gap-[16px] pt-[18px] pb-[18px]", [
        div(classes: "min-w-0 flex-1 flex flex-col gap-[6px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("VENUE")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[19px] font-normal",
            [.text("Parangkusumo")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[6px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
            [.text("ROLE")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[15px]/[19px] font-normal",
            [.text("Official Photographer")],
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
            [.text("ORGANIZER")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[21px] font-normal",
            [.text("Nada Senja Organizer")],
          ),
        ]),
        const div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("VENUE")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[21px] font-normal",
            [.text("Pantai Parangkusumo")],
          ),
        ]),
        const div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("DATE")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[21px] font-normal",
            [.text("15 — 17 Aug 2025")],
          ),
        ]),
        const div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("ROLE")],
          ),
          span(
            classes: "text-ink w-fit max-w-full text-[17px]/[21px] font-normal",
            [.text("Official Photographer")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[10px]", [
          const span(
            classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
            [.text("ALSO FILMED")],
          ),
          action(
            "/film/nada-senja",
            "text-ink w-fit max-w-full text-[17px]/[21px] font-medium",
            [const .text("Watch aftermovie →")],
          ),
        ]),
      ]),
      const div(classes: "bg-line w-full min-h-[1px]", []),
    ],
  ),
);
