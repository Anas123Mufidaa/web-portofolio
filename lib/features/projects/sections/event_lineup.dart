import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component eventLineup() => variants(
  mobile: section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[14px] pr-[20px] pb-[40px] pl-[20px]",
    [
      const span(
        classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
        [.text("BANDS ON STAGE")],
      ),
      div(classes: "w-full flex gap-[8px] flex-wrap", [
        action(
          "/band/arunika",
          "bg-ink rounded-pill flex gap-[6px] pt-[10px] pr-[16px] pb-[10px] pl-[16px]",
          [
            const span(classes: "text-white text-[14px]/[18px] font-normal", [
              .text("Arunika ↗"),
            ]),
          ],
        ),
        const div(
          attributes: unavailable,
          classes: "bg-ink rounded-pill flex gap-[6px] pt-[10px] pr-[16px] pb-[10px] pl-[16px]",
          [
            span(classes: "text-white text-[14px]/[18px] font-normal", [
              .text("Swara Bumi ↗"),
            ]),
          ],
        ),
        const div(
          attributes: unavailable,
          classes: "bg-ink rounded-pill flex gap-[6px] pt-[10px] pr-[16px] pb-[10px] pl-[16px]",
          [
            span(classes: "text-white text-[14px]/[18px] font-normal", [
              .text("The Senandika ↗"),
            ]),
          ],
        ),
        const div(
          classes: "border border-[#d9d9d9] rounded-pill flex flex-col pt-[10px] pr-[16px] pb-[10px] pl-[16px]",
          [
            span(
              classes:
                  "text-ink w-fit max-w-full text-[14px]/[18px] font-normal",
              [.text("Langit Teduh")],
            ),
          ],
        ),
        const div(
          classes: "border border-[#d9d9d9] rounded-pill flex flex-col pt-[10px] pr-[16px] pb-[10px] pl-[16px]",
          [
            span(
              classes:
                  "text-muted w-fit max-w-full text-[14px]/[18px] font-normal",
              [.text("+ 20 more")],
            ),
          ],
        ),
      ]),
    ],
  ),
  desktop: section(
    classes: "w-full mx-auto max-w-[1440px] flex gap-[80px] pr-[min(5.55556vw,80px)] pb-[96px] pl-[min(5.55556vw,80px)]",
    [
      const span(
        classes: "text-muted min-w-0 basis-[400px] text-[12px]/[15px] font-medium tracking-[2.4px]",
        [.text("BANDS ON STAGE")],
      ),
      div(classes: "min-w-0 flex-1 flex gap-[10px] flex-wrap", [
        action(
          "/band/arunika",
          "bg-ink rounded-pill flex gap-[8px] pt-[12px] pr-[20px] pb-[12px] pl-[20px]",
          [
            const span(classes: "text-white text-[15px]/[19px] font-normal", [
              .text("Arunika"),
            ]),
            const span(classes: "text-white text-[13px]/[16px] font-normal", [
              .text("↗"),
            ]),
          ],
        ),
        const div(
          attributes: unavailable,
          classes: "bg-ink rounded-pill flex gap-[8px] pt-[12px] pr-[20px] pb-[12px] pl-[20px]",
          [
            span(classes: "text-white text-[15px]/[19px] font-normal", [
              .text("Swara Bumi"),
            ]),
            span(classes: "text-white text-[13px]/[16px] font-normal", [
              .text("↗"),
            ]),
          ],
        ),
        const div(
          attributes: unavailable,
          classes: "bg-ink rounded-pill flex gap-[8px] pt-[12px] pr-[20px] pb-[12px] pl-[20px]",
          [
            span(classes: "text-white text-[15px]/[19px] font-normal", [
              .text("The Senandika"),
            ]),
            span(classes: "text-white text-[13px]/[16px] font-normal", [
              .text("↗"),
            ]),
          ],
        ),
        const div(
          classes: "border border-[#d9d9d9] rounded-pill flex flex-col pt-[12px] pr-[20px] pb-[12px] pl-[20px]",
          [
            span(
              classes:
                  "text-ink w-fit max-w-full text-[15px]/[19px] font-normal",
              [.text("Langit Teduh")],
            ),
          ],
        ),
        const div(
          classes: "border border-[#d9d9d9] rounded-pill flex flex-col pt-[12px] pr-[20px] pb-[12px] pl-[20px]",
          [
            span(
              classes:
                  "text-ink w-fit max-w-full text-[15px]/[19px] font-normal",
              [.text("Rimba Kota")],
            ),
          ],
        ),
        const div(
          classes: "border border-[#d9d9d9] rounded-pill flex flex-col pt-[12px] pr-[20px] pb-[12px] pl-[20px]",
          [
            span(
              classes:
                  "text-ink w-fit max-w-full text-[15px]/[19px] font-normal",
              [.text("Sora & The Tides")],
            ),
          ],
        ),
        const div(
          classes: "border border-[#d9d9d9] rounded-pill flex flex-col pt-[12px] pr-[20px] pb-[12px] pl-[20px]",
          [
            span(
              classes:
                  "text-muted w-fit max-w-full text-[15px]/[19px] font-normal",
              [.text("+ 18 more")],
            ),
          ],
        ),
      ]),
    ],
  ),
);
