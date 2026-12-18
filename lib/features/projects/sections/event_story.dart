import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component eventStory() => variants(
  mobile: section(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col gap-[14px] pt-[40px] pr-[20px] pb-[32px] pl-[20px]",
    [
      const span(
        classes: "text-muted w-fit max-w-full text-[11px]/[14px] font-medium tracking-[2.2px]",
        [.text("ABOUT THE EVENT")],
      ),
      const p(classes: "text-ink w-full text-[22px]/[30px] font-light", [
        .text(
          "A sunset festival on the south coast — twenty thousand people, two stages, three golden hours.",
        ),
      ]),
      action(
        "/film/nada-senja",
        "text-ink w-fit max-w-full text-[11px]/[14px] font-semibold tracking-[2.2px] whitespace-pre-wrap",
        [const .text("WATCH THE AFTERMOVIE  →")],
      ),
    ],
  ),
  desktop: const section(
    classes: "w-full mx-auto max-w-[1440px] flex gap-[80px] pt-[96px] pr-[min(5.55556vw,80px)] pb-[64px] pl-[min(5.55556vw,80px)]",
    [
      span(
        classes: "text-muted min-w-0 basis-[400px] text-[12px]/[15px] font-medium tracking-[2.4px]",
        [.text("ABOUT THE EVENT")],
      ),
      div(classes: "min-w-0 flex-1 flex flex-col gap-[24px]", [
        p(classes: "text-ink w-full text-[28px]/[40px] font-light", [
          .text(
            "A sunset festival on the south coast of Yogyakarta — twenty thousand people, two stages and three golden hours.",
          ),
        ]),
        p(classes: "text-copy w-full text-[17px]/[28px] font-normal", [
          .text(
            "As official photographer I covered performances, backstage and the crowd, delivering daily highlights for the festival's media team.",
          ),
        ]),
      ]),
    ],
  ),
);
