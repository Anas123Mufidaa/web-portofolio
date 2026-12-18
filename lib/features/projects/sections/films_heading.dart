import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component filmsHeading() => variants(
  mobile: const Component.fragment([
    section(
      classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[16px] pt-[56px] pr-[20px] pb-[32px] pl-[20px]",
      [
        span(
          classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px] whitespace-pre-wrap",
          [.text("WORKS  —  06 PROJECTS")],
        ),
        h1(classes: "text-ink w-fit max-w-full text-[48px]/[54px] font-light", [
          .text("Film & Video"),
        ]),
        p(classes: "text-copy w-full text-[15px]/[24px] font-normal", [
          .text(
            "Aftermovies, music videos, brand stories and short documentaries.",
          ),
        ]),
      ],
    ),
  ]),
  desktop: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[24px] pt-[100px] pr-[min(5.55556vw,80px)] pb-[0px] pl-[min(5.55556vw,80px)]",
    [
      span(
        classes: "text-muted w-fit max-w-full text-[12px]/[15px] font-medium tracking-[2.4px] whitespace-pre-wrap",
        [.text("WORKS  —  06 PROJECTS")],
      ),
      div(classes: "w-full flex justify-between items-end", [
        h1(classes: "text-ink text-[min(5.5556vw,80px)]/[88px] font-light", [
          .text("Film & Video"),
        ]),
        p(classes: "text-copy text-[16px]/[26px] font-normal", [
          .text("Aftermovies, music videos, brand stories and short"),
          br(),
          .text("documentaries — directed, shot and edited by Faris."),
        ]),
      ]),
    ],
  ),
);
