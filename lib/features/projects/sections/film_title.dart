import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component filmTitle() => variants(
  mobile: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[12px] pr-[20px] pb-[28px] pl-[20px]",
    [
      span(
        classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
        [.text("AFTERMOVIE")],
      ),
      h1(classes: "text-ink w-full text-[34px]/[40px] font-light", [
        .text("Nada Senja Festival 2025 — Official Aftermovie"),
      ]),
    ],
  ),
  desktop: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[20px] pr-[min(5.55556vw,80px)] pb-[48px] pl-[min(5.55556vw,80px)]",
    [
      span(
        classes: "text-muted w-fit max-w-full text-[12px]/[15px] font-medium tracking-[2.4px]",
        [.text("AFTERMOVIE")],
      ),
      h1(
        classes: "text-ink w-fit max-w-full text-[min(4.4444vw,64px)]/[72px] font-light whitespace-pre-wrap",
        [
          .text("Nada Senja Festival 2025 —"),
          br(),
          .text("Official Aftermovie"),
        ],
      ),
    ],
  ),
);
