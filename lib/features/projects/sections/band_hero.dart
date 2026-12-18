import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/photo.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component bandHero() => variants(
  mobile: section(
    classes: "w-full flex flex-col gap-[10px] justify-end pr-[20px] pb-[32px] pl-[20px] relative isolate min-h-[560px] bg-ink",
    [
      photo("drummer", priority: true),
      const div(classes: 'shade', []),
      action(
        "/band",
        "text-white/80 w-fit max-w-full text-[10px]/[13px] font-medium tracking-[2px] whitespace-pre-wrap",
        [const .text("←  PHOTOGRAPHY  /  BAND")],
      ),
      const h1(
        classes: "text-white w-fit max-w-full text-[56px]/[62px] font-light",
        [.text("Arunika")],
      ),
      const span(classes: "text-white w-full text-[16px]/[22px] font-light", [
        .text("“Pulang” Tour 2025 — 8 cities across Java"),
      ]),
    ],
  ),
  desktop: section(
    classes: "w-full flex flex-col gap-[16px] justify-end pr-[min(5.55556vw,80px)] pb-[80px] pl-[min(5.55556vw,80px)] relative isolate min-h-[760px] bg-ink",
    [
      photo("drummer", priority: true),
      const div(classes: 'shade', []),
      action(
        "/band",
        "text-white/80 w-fit max-w-full text-[12px]/[15px] font-medium tracking-[2.4px] whitespace-pre-wrap",
        [const .text("←  PHOTOGRAPHY  /  BAND")],
      ),
      const h1(
        classes: "text-white w-fit max-w-full text-[min(7.7778vw,112px)]/[120px] font-light",
        [.text("Arunika")],
      ),
      const span(
        classes: "text-white w-fit max-w-full text-[22px]/[28px] font-light",
        [.text("“Pulang” Tour 2025 — 8 cities across Java")],
      ),
    ],
  ),
);
