import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component bandsHeading() => variants(
  mobile: const Component.fragment([
    section(
      classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[16px] pt-[56px] pr-[20px] pb-[24px] pl-[20px]",
      [
        span(
          classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px] whitespace-pre-wrap",
          [.text("PHOTOGRAPHY  /  BAND")],
        ),
        h1(classes: "text-ink w-full text-[44px]/[50px] font-light", [
          .text("Bands I've worked with."),
        ]),
        p(classes: "text-copy w-full text-[15px]/[24px] font-normal", [
          .text(
            "From sold-out tours to intimate press shoots — bands who trusted me with their story.",
          ),
        ]),
        div(classes: "w-fit max-w-full flex gap-[32px] pt-[8px]", [
          div(classes: "flex flex-col gap-[4px]", [
            span(
              classes:
                  "text-ink w-fit max-w-full text-[30px]/[38px] font-light",
              [.text("12")],
            ),
            span(
              classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
              [.text("BANDS")],
            ),
          ]),
          div(classes: "flex flex-col gap-[4px]", [
            span(
              classes:
                  "text-ink w-fit max-w-full text-[30px]/[38px] font-light",
              [.text("40+")],
            ),
            span(
              classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
              [.text("SHOWS")],
            ),
          ]),
          div(classes: "flex flex-col gap-[4px]", [
            span(
              classes:
                  "text-ink w-fit max-w-full text-[30px]/[38px] font-light",
              [.text("9")],
            ),
            span(
              classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
              [.text("CITIES")],
            ),
          ]),
        ]),
      ],
    ),
  ]),
  desktop: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[24px] pt-[100px] pr-[min(5.55556vw,80px)] pb-[0px] pl-[min(5.55556vw,80px)]",
    [
      span(
        classes: "text-muted w-fit max-w-full text-[12px]/[15px] font-medium tracking-[2.4px] whitespace-pre-wrap",
        [.text("PHOTOGRAPHY  /  BAND")],
      ),
      div(classes: "w-full flex justify-between items-end", [
        h1(
          classes: "text-ink text-[min(5.5556vw,80px)]/[88px] font-light whitespace-pre-wrap",
          [.text("Bands I've"), br(), .text("worked with.")],
        ),
        div(classes: "flex gap-[56px]", [
          div(classes: "flex flex-col gap-[6px]", [
            h2(
              classes: "text-ink w-fit max-w-full text-[min(3.0556vw,44px)]/[55px] font-light",
              [.text("12")],
            ),
            span(
              classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
              [.text("BANDS")],
            ),
          ]),
          div(classes: "flex flex-col gap-[6px]", [
            h2(
              classes: "text-ink w-fit max-w-full text-[min(3.0556vw,44px)]/[55px] font-light",
              [.text("40+")],
            ),
            span(
              classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
              [.text("SHOWS")],
            ),
          ]),
          div(classes: "flex flex-col gap-[6px]", [
            h2(
              classes: "text-ink w-fit max-w-full text-[min(3.0556vw,44px)]/[55px] font-light",
              [.text("9")],
            ),
            span(
              classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
              [.text("CITIES")],
            ),
          ]),
        ]),
      ]),
      p(
        classes:
            "text-copy w-full max-w-[620px] text-[17px]/[28px] font-normal",
        [
          .text(
            "From sold-out tours to intimate press shoots — these are the bands who trusted me to capture their story on stage and off it.",
          ),
        ],
      ),
    ],
  ),
);
