import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/features/contact/project_form.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component contactContact() => variants(
  mobile: Component.fragment([
    const section(
      classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[18px] pt-[48px] pr-[20px] pb-[32px] pl-[20px]",
      [
        span(
          classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
          [.text("CONTACT")],
        ),
        h1(classes: "text-ink w-full text-[44px]/[50px] font-light", [
          .text("Let's make something together."),
        ]),
        p(classes: "text-copy w-full text-[15px]/[24px] font-normal", [
          .text(
            "Got a film, a tour or an event coming up? Tell me about it — I reply within 24 hours.",
          ),
        ]),
      ],
    ),
    section(
      classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[20px] pr-[20px] pb-[40px] pl-[20px]",
      [
        div(classes: "w-full flex flex-col", [
          const div(classes: "bg-line w-full min-h-[1px]", []),
          div(classes: "w-full flex flex-col gap-[6px] pt-[16px] pb-[16px]", [
            const span(
              classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
              [.text("EMAIL")],
            ),
            action(
              "mailto:hello@farisanugrah.com",
              "text-ink w-fit max-w-full text-[16px]/[20px] font-normal",
              [const .text("hello@farisanugrah.com")],
            ),
          ]),
          const div(classes: "bg-line w-full min-h-[1px]", []),
          div(classes: "w-full flex flex-col gap-[6px] pt-[16px] pb-[16px]", [
            const span(
              classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
              [.text("INSTAGRAM")],
            ),
            action(
              null,
              "text-ink w-fit max-w-full text-[16px]/[20px] font-normal",
              [const .text("@farisanugrah")],
            ),
          ]),
          const div(classes: "bg-line w-full min-h-[1px]", []),
          const div(
            classes: "w-full flex flex-col gap-[6px] pt-[16px] pb-[16px]",
            [
              span(
                classes: "text-muted w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
                [.text("BASED IN")],
              ),
              span(
                classes:
                    "text-ink w-fit max-w-full text-[16px]/[20px] font-normal",
                [.text("Yogyakarta — available nationwide")],
              ),
            ],
          ),
          const div(classes: "bg-line w-full min-h-[1px]", []),
        ]),
        action(
          null,
          "bg-ink w-full flex gap-[8px] justify-center pt-[16px] pb-[16px]",
          [
            const span(
              classes: "text-white text-[11px]/[14px] font-semibold tracking-[2.2px] whitespace-pre-wrap",
              [.text("CHAT ON WHATSAPP  ↗")],
            ),
          ],
        ),
      ],
    ),
    projectForm(true),
  ]),
  desktop: section(
    classes: "w-full mx-auto max-w-[1440px] flex gap-[120px] pt-[100px] pr-[min(5.55556vw,80px)] pb-[160px] pl-[min(5.55556vw,80px)]",
    [
      div(classes: "min-w-0 basis-[520px] flex flex-col gap-[40px]", [
        const span(
          classes: "text-muted w-fit max-w-full text-[12px]/[15px] font-medium tracking-[2.4px]",
          [.text("CONTACT")],
        ),
        const h1(
          classes: "text-ink w-fit max-w-full text-[min(5.5556vw,80px)]/[88px] font-light whitespace-pre-wrap",
          [
            .text("Let's make"),
            br(),
            .text("something"),
            br(),
            .text("together."),
          ],
        ),
        const p(classes: "text-copy w-full text-[18px]/[30px] font-normal", [
          .text(
            "Got a film, a tour or an event coming up? Tell me a little about it and I'll get back to you within 24 hours.",
          ),
        ]),
        div(classes: "w-full flex flex-col", [
          const div(classes: "bg-line w-full min-h-[1px]", []),
          div(classes: "w-full flex justify-between pt-[22px] pb-[22px]", [
            const span(
              classes:
                  "text-muted text-[11px]/[14px] font-medium tracking-[2.2px]",
              [.text("EMAIL")],
            ),
            action(
              "mailto:hello@farisanugrah.com",
              "text-ink text-[17px]/[21px] font-normal",
              [const .text("hello@farisanugrah.com")],
            ),
          ]),
          const div(classes: "bg-line w-full min-h-[1px]", []),
          div(classes: "w-full flex justify-between pt-[22px] pb-[22px]", [
            const span(
              classes:
                  "text-muted text-[11px]/[14px] font-medium tracking-[2.2px]",
              [.text("WHATSAPP")],
            ),
            action(null, "text-ink text-[17px]/[21px] font-normal", [
              const .text("+62 812 0000 0000"),
            ]),
          ]),
          const div(classes: "bg-line w-full min-h-[1px]", []),
          div(classes: "w-full flex justify-between pt-[22px] pb-[22px]", [
            const span(
              classes:
                  "text-muted text-[11px]/[14px] font-medium tracking-[2.2px]",
              [.text("INSTAGRAM")],
            ),
            action(null, "text-ink text-[17px]/[21px] font-normal", [
              const .text("@farisanugrah"),
            ]),
          ]),
          const div(classes: "bg-line w-full min-h-[1px]", []),
          const div(classes: "w-full flex justify-between pt-[22px] pb-[22px]", [
            span(
              classes:
                  "text-muted text-[11px]/[14px] font-medium tracking-[2.2px]",
              [.text("BASED IN")],
            ),
            span(classes: "text-ink text-[17px]/[21px] font-normal", [
              .text("Yogyakarta — available nationwide"),
            ]),
          ]),
          const div(classes: "bg-line w-full min-h-[1px]", []),
        ]),
        action(
          null,
          "bg-ink w-fit max-w-full flex gap-[10px] items-center pt-[18px] pr-[32px] pb-[18px] pl-[32px]",
          [
            const span(
              classes: "text-white text-[12px]/[15px] font-semibold tracking-[2.4px]",
              [.text("CHAT ON WHATSAPP")],
            ),
            const span(classes: "text-white text-[13px]/[16px] font-medium", [
              .text("↗"),
            ]),
          ],
        ),
      ]),
      projectForm(false),
    ],
  ),
);
