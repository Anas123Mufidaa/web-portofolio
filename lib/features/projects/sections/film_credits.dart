import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component filmCredits() => variants(
  mobile: const section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[4px] pt-[56px] pr-[20px] pb-[56px] pl-[20px]",
    [
      span(
        classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
        [.text("CREDITS")],
      ),
      div(classes: "w-full flex justify-between pt-[14px] pb-[14px]", [
        span(classes: "text-copy text-[14px]/[18px] font-normal", [
          .text("Director & Editor"),
        ]),
        span(classes: "text-ink text-[14px]/[18px] font-medium", [
          .text("Faris Anugrah"),
        ]),
      ]),
      div(classes: "bg-line w-full min-h-[1px]", []),
      div(classes: "w-full flex justify-between pt-[14px] pb-[14px]", [
        span(classes: "text-copy text-[14px]/[18px] font-normal", [
          .text("Camera Operator"),
        ]),
        span(classes: "text-ink text-[14px]/[18px] font-medium", [
          .text("Dimas Pratama"),
        ]),
      ]),
      div(classes: "bg-line w-full min-h-[1px]", []),
      div(classes: "w-full flex justify-between pt-[14px] pb-[14px]", [
        span(classes: "text-copy text-[14px]/[18px] font-normal", [
          .text("Drone Pilot"),
        ]),
        span(classes: "text-ink text-[14px]/[18px] font-medium", [
          .text("Raka Aditya"),
        ]),
      ]),
    ],
  ),
  desktop: const section(
    classes: "w-full mx-auto max-w-[1440px] flex gap-[80px] pt-[120px] pr-[min(5.55556vw,80px)] pb-[120px] pl-[min(5.55556vw,80px)]",
    [
      span(
        classes: "text-muted min-w-0 basis-[400px] text-[12px]/[15px] font-medium tracking-[2.4px]",
        [.text("CREDITS")],
      ),
      div(classes: "min-w-0 flex-1 flex flex-col", [
        div(
          classes: "shadow-[inset_0_-1px_#e5e5e5] w-full flex justify-between pt-[18px] pb-[18px]",
          [
            span(classes: "text-copy text-[16px]/[20px] font-normal", [
              .text("Director & Editor"),
            ]),
            span(classes: "text-ink text-[16px]/[20px] font-medium", [
              .text("Faris Anugrah"),
            ]),
          ],
        ),
        div(
          classes: "shadow-[inset_0_-1px_#e5e5e5] w-full flex justify-between pt-[18px] pb-[18px]",
          [
            span(classes: "text-copy text-[16px]/[20px] font-normal", [
              .text("Director of Photography"),
            ]),
            span(classes: "text-ink text-[16px]/[20px] font-medium", [
              .text("Faris Anugrah"),
            ]),
          ],
        ),
        div(
          classes: "shadow-[inset_0_-1px_#e5e5e5] w-full flex justify-between pt-[18px] pb-[18px]",
          [
            span(classes: "text-copy text-[16px]/[20px] font-normal", [
              .text("Camera Operator"),
            ]),
            span(classes: "text-ink text-[16px]/[20px] font-medium", [
              .text("Dimas Pratama"),
            ]),
          ],
        ),
        div(
          classes: "shadow-[inset_0_-1px_#e5e5e5] w-full flex justify-between pt-[18px] pb-[18px]",
          [
            span(classes: "text-copy text-[16px]/[20px] font-normal", [
              .text("Drone Pilot"),
            ]),
            span(classes: "text-ink text-[16px]/[20px] font-medium", [
              .text("Raka Aditya"),
            ]),
          ],
        ),
        div(
          classes: "shadow-[inset_0_-1px_#e5e5e5] w-full flex justify-between pt-[18px] pb-[18px]",
          [
            span(classes: "text-copy text-[16px]/[20px] font-normal", [
              .text("Colorist"),
            ]),
            span(classes: "text-ink text-[16px]/[20px] font-medium", [
              .text("Faris Anugrah"),
            ]),
          ],
        ),
      ]),
    ],
  ),
);
