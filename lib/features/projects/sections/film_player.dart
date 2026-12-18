import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/photo.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component filmPlayer() => variants(
  mobile: section(
    attributes: unavailable,
    classes: "w-full flex flex-col justify-center items-center relative isolate min-h-[211px] bg-ink",
    [
      photo("sunset_stage", priority: true),
      const div(classes: 'absolute inset-0 -z-10 bg-black/35', []),
      const div(
        classes: "bg-white/15 border border-white rounded-pill w-full max-w-[64px] flex flex-col justify-center items-center min-h-[64px]",
        [img(src: '/assets/icons/play.png', alt: '', width: 22)],
      ),
      const span(
        classes: "absolute top-[186px] left-[16px] text-white text-[11px]/[14px] font-medium tracking-[1.2px]",
        [.text("03:42")],
      ),
    ],
  ),
  desktop: section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col pr-[min(5.55556vw,80px)] pl-[min(5.55556vw,80px)]",
    [
      div(
        attributes: unavailable,
        classes: "w-full flex flex-col justify-center items-center relative isolate min-h-[720px] bg-ink",
        [
          photo("sunset_stage", priority: true),
          const div(classes: 'absolute inset-0 -z-10 bg-black/35', []),
          action(
            null,
            "bg-white/15 border border-white rounded-pill w-full max-w-[104px] flex flex-col justify-center items-center min-h-[104px]",
            [const img(src: '/assets/icons/play.png', alt: '', width: 34)],
            label: "Play video",
          ),
          const span(
            classes: "absolute top-[680px] left-[32px] text-white text-[13px]/[16px] font-medium tracking-[1.5px]",
            [.text("03:42")],
          ),
          action(
            null,
            "absolute top-[680px] right-[19px] text-white text-[11px]/[14px] font-medium tracking-[2.2px] whitespace-pre-wrap",
            [const .text("WATCH ON YOUTUBE  ↗")],
          ),
        ],
      ),
    ],
  ),
);
