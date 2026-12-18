import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component aboutServices() => variants(
  mobile: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[32px] pr-[20px] pb-[64px] pl-[20px]",
    [
      span(
        classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
        [.text("WHAT I DO")],
      ),
      div(classes: "w-full flex flex-col gap-[12px]", [
        div(classes: "bg-ink w-full min-h-[1px]", []),
        span(
          classes: "text-ink w-fit max-w-full text-[24px]/[30px] font-normal whitespace-pre-wrap",
          [.text("01  Film & Video")],
        ),
        p(classes: "text-copy w-full text-[15px]/[24px] font-normal", [
          .text(
            "Aftermovies, music videos, company profiles and short documentaries.",
          ),
        ]),
      ]),
      div(classes: "w-full flex flex-col gap-[12px]", [
        div(classes: "bg-ink w-full min-h-[1px]", []),
        span(
          classes: "text-ink w-fit max-w-full text-[24px]/[30px] font-normal whitespace-pre-wrap",
          [.text("02  Band Photography")],
        ),
        span(classes: "text-copy w-full text-[15px]/[24px] font-normal", [
          .text("Live concerts, tours, press photos and album artwork."),
        ]),
      ]),
      div(classes: "w-full flex flex-col gap-[12px]", [
        div(classes: "bg-ink w-full min-h-[1px]", []),
        span(
          classes: "text-ink w-fit max-w-full text-[24px]/[30px] font-normal whitespace-pre-wrap",
          [.text("03  Event Photography")],
        ),
        p(classes: "text-copy w-full text-[15px]/[24px] font-normal", [
          .text(
            "Festivals, concerts, exhibitions and launches — with same-day highlights.",
          ),
        ]),
      ]),
    ],
  ),
  desktop: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[48px] pr-[min(5.55556vw,80px)] pb-[140px] pl-[min(5.55556vw,80px)]",
    [
      span(
        classes: "text-muted w-fit max-w-full text-[12px]/[15px] font-medium tracking-[2.4px]",
        [.text("WHAT I DO")],
      ),
      div(classes: "w-full flex gap-[48px]", [
        div(classes: "min-w-0 flex-1 flex flex-col gap-[20px] pt-[32px]", [
          div(classes: "bg-ink w-full min-h-[1px]", []),
          span(
            classes: "text-muted w-fit max-w-full text-[13px]/[16px] font-medium tracking-[2px]",
            [.text("01")],
          ),
          h2(
            classes: "text-ink w-fit max-w-full text-[32px]/[40px] font-normal",
            [.text("Film & Video")],
          ),
          p(classes: "text-copy w-full text-[16px]/[26px] font-normal", [
            .text(
              "Aftermovies, music videos, company profiles and short documentaries — from concept to final grade.",
            ),
          ]),
          span(
            classes: "text-ink w-fit max-w-full text-[14px]/[18px] font-medium whitespace-pre-wrap",
            [.text("Directing  ·  Cinematography  ·  Drone")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[20px] pt-[32px]", [
          div(classes: "bg-ink w-full min-h-[1px]", []),
          span(
            classes: "text-muted w-fit max-w-full text-[13px]/[16px] font-medium tracking-[2px]",
            [.text("02")],
          ),
          h2(
            classes: "text-ink w-fit max-w-full text-[32px]/[40px] font-normal",
            [.text("Band Photography")],
          ),
          p(classes: "text-copy w-full text-[16px]/[26px] font-normal", [
            .text(
              "Live concerts, tours, press photos and album artwork for bands who want their stage energy on record.",
            ),
          ]),
          span(
            classes: "text-ink w-fit max-w-full text-[14px]/[18px] font-medium whitespace-pre-wrap",
            [.text("Concert  ·  Tour  ·  Press Kit")],
          ),
        ]),
        div(classes: "min-w-0 flex-1 flex flex-col gap-[20px] pt-[32px]", [
          div(classes: "bg-ink w-full min-h-[1px]", []),
          span(
            classes: "text-muted w-fit max-w-full text-[13px]/[16px] font-medium tracking-[2px]",
            [.text("03")],
          ),
          h2(
            classes: "text-ink w-fit max-w-full text-[32px]/[40px] font-normal",
            [.text("Event Photography")],
          ),
          p(classes: "text-copy w-full text-[16px]/[26px] font-normal", [
            .text(
              "Official and media coverage for festivals, concerts, exhibitions and launches — with same-day highlights.",
            ),
          ]),
          span(
            classes: "text-ink w-fit max-w-full text-[14px]/[18px] font-medium whitespace-pre-wrap",
            [.text("Festival  ·  Concert  ·  Exhibition")],
          ),
        ]),
      ]),
    ],
  ),
);
