import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component aboutTrusted() => variants(
  mobile: const section(
    classes: "bg-panel w-full mx-auto max-w-[1440px] flex flex-col gap-[28px] items-center pt-[56px] pr-[20px] pb-[56px] pl-[20px]",
    [
      span(
        classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
        [.text("TRUSTED BY")],
      ),
      div(
        classes:
            "w-full flex gap-x-[28px] gap-y-[18px] flex-wrap justify-center",
        [
          span(
            classes: "text-[#a8a8a8] text-[16px]/[20px] font-semibold tracking-[2.5px]",
            [.text("ARUNIKA")],
          ),
          span(classes: "text-[#a8a8a8] text-[18px]/[23px] font-light", [
            .text("The Senandika"),
          ]),
          span(
            classes:
                "text-[#a8a8a8] text-[14px]/[18px] font-medium tracking-[3px]",
            [.text("LEMBAYUNG SORE")],
          ),
          span(classes: "text-[#a8a8a8] text-[18px]/[23px] font-bold", [
            .text("Nada Senja Fest"),
          ]),
          span(
            classes:
                "text-[#a8a8a8] text-[16px]/[20px] font-light tracking-[4px]",
            [.text("KALIMAYA")],
          ),
          span(classes: "text-[#a8a8a8] text-[18px]/[23px] font-medium", [
            .text("Kopi Lereng"),
          ]),
        ],
      ),
    ],
  ),
  desktop: const section(
    classes: "bg-panel w-full mx-auto max-w-[1440px] flex flex-col gap-[40px] items-center pt-[96px] pr-[min(5.55556vw,80px)] pb-[96px] pl-[min(5.55556vw,80px)]",
    [
      span(
        classes: "text-muted w-fit max-w-full text-[12px]/[15px] font-medium tracking-[2.4px]",
        [.text("TRUSTED BY BANDS, BRANDS & ORGANIZERS")],
      ),
      div(classes: "w-full flex justify-between items-center flex-wrap", [
        span(
          classes:
              "text-[#a8a8a8] text-[22px]/[28px] font-semibold tracking-[3px]",
          [.text("ARUNIKA")],
        ),
        span(classes: "text-[#a8a8a8] text-[24px]/[30px] font-light", [
          .text("The Senandika"),
        ]),
        span(
          classes:
              "text-[#a8a8a8] text-[18px]/[23px] font-medium tracking-[4px]",
          [.text("LEMBAYUNG SORE")],
        ),
        span(classes: "text-[#a8a8a8] text-[24px]/[30px] font-bold", [
          .text("Nada Senja Fest"),
        ]),
        span(
          classes:
              "text-[#a8a8a8] text-[22px]/[28px] font-light tracking-[6px]",
          [.text("KALIMAYA")],
        ),
        span(classes: "text-[#a8a8a8] text-[24px]/[30px] font-medium", [
          .text("Kopi Lereng"),
        ]),
      ]),
    ],
  ),
);
