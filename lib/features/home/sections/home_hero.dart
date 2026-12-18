import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/photo.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/app_icon.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component homeHero() => variants(
  mobile: section(
    classes: "w-full flex flex-col justify-end pr-[20px] pb-[40px] pl-[20px] relative isolate min-h-[640px] bg-ink",
    [
      photo("projector", priority: true),
      const div(classes: 'shade', []),
      div(classes: "w-full flex flex-col gap-[18px]", [
        const span(
          classes: "text-white/80 w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px]",
          [.text("FILMMAKER & PHOTOGRAPHER")],
        ),
        const h1(classes: "text-white w-full text-[40px]/[46px] font-light", [
          .text("Stories told through light & motion."),
        ]),
        div(classes: "w-fit max-w-full flex gap-[14px] items-center pt-[8px]", [
          action(
            null,
            "bg-ink/70 flex gap-[8px] items-center pt-[14px] pr-[22px] pb-[14px] pl-[22px]",
            [
              playIcon,
              const span(
                classes: "text-white text-[11px]/[14px] font-medium tracking-[2.2px]",
                [.text("PLAY SHOWREEL")],
              ),
            ],
          ),
          const span(
            classes:
                "text-white/70 text-[11px]/[14px] font-normal tracking-[1.5px]",
            [.text("02:14")],
          ),
        ]),
      ]),
    ],
  ),
  desktop: section(
    classes: "w-full flex flex-col justify-end pr-[min(5.55556vw,80px)] pb-[96px] pl-[min(5.55556vw,80px)] relative isolate min-h-[811px] bg-ink",
    [
      photo("projector", priority: true),
      const div(classes: 'shade', []),
      div(classes: "w-fit max-w-full flex flex-col gap-[28px]", [
        const span(
          classes: "text-white/80 w-fit max-w-full text-[12px]/[15px] font-medium tracking-[2.4px] whitespace-pre-wrap",
          [.text("FILMMAKER & PHOTOGRAPHER  —  YOGYAKARTA, INDONESIA")],
        ),
        const h1(
          classes: "text-white w-fit max-w-full text-[min(5.5556vw,80px)]/[88px] font-light whitespace-pre-wrap",
          [.text("Stories told through"), br(), .text("light & motion.")],
        ),
        div(
          classes: "w-fit max-w-full flex gap-[24px] items-center pt-[12px]",
          [
            action(
              null,
              "bg-ink/70 flex gap-[10px] items-center pt-[16px] pr-[28px] pb-[16px] pl-[28px]",
              [
                playIcon,
                const span(
                  classes: "text-white text-[12px]/[15px] font-medium tracking-[2.4px]",
                  [.text("PLAY SHOWREEL")],
                ),
              ],
            ),
            const span(
              classes: "text-white/70 text-[12px]/[15px] font-normal tracking-[1.8px] whitespace-pre-wrap",
              [.text("SHOWREEL 2025  ·  02:14")],
            ),
          ],
        ),
      ]),
      action(
        "#films",
        "absolute top-[744px] right-[89px] text-white/70 text-[11px]/[14px] font-medium tracking-[2.2px] whitespace-pre-wrap",
        [const .text("SCROLL  ↓")],
      ),
    ],
  ),
);
