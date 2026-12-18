import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component bandTestimonial() => variants(
  mobile: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[18px] items-center pt-[72px] pr-[28px] pb-[72px] pl-[28px]",
    [
      span(
        classes: "text-[#d0d0d0] w-fit max-w-full text-[64px]/[40px] font-light text-center",
        [.text("“")],
      ),
      p(classes: "text-ink w-full text-[22px]/[30px] font-light text-center", [
        .text(
          "Faris doesn't just shoot the show — he catches the moments we didn't even know happened.",
        ),
      ]),
      span(
        classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px] text-center",
        [.text("RAKA — VOCALIST, ARUNIKA")],
      ),
    ],
  ),
  desktop: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[28px] items-center pt-[140px] pr-[200px] pb-[140px] pl-[200px]",
    [
      span(
        classes: "text-[#d0d0d0] w-fit max-w-full text-[min(6.6667vw,96px)]/[64px] font-light text-center",
        [.text("“")],
      ),
      h2(classes: "text-ink w-full text-[34px]/[46px] font-light text-center", [
        .text(
          "Faris doesn't just shoot the show — he catches the moments we didn't even know happened.",
        ),
      ]),
      span(
        classes: "text-muted w-fit max-w-full text-[12px]/[15px] font-medium tracking-[2.4px] text-center whitespace-pre-wrap",
        [.text("RAKA  —  VOCALIST, ARUNIKA")],
      ),
    ],
  ),
);
