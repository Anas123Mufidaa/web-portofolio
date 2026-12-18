import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/app_button.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component filmBreadcrumb() => variants(
  mobile: section(
    classes: "w-full mx-auto max-w-[1440px] flex justify-between pt-[24px] pr-[20px] pb-[24px] pl-[20px]",
    [
      action(
        "/film",
        "text-ink text-[11px]/[14px] font-medium tracking-[2.2px] whitespace-pre-wrap",
        [const .text("←  FILM & VIDEO")],
      ),
      const span(
        classes: "text-muted text-[11px]/[14px] font-medium tracking-[2.2px]",
        [.text("01 / 06")],
      ),
    ],
  ),
  desktop: section(
    classes: "w-full mx-auto max-w-[1440px] flex justify-between pt-[48px] pr-[min(5.55556vw,80px)] pb-[40px] pl-[min(5.55556vw,80px)]",
    [
      action(
        "/film",
        "text-ink text-[12px]/[15px] font-medium tracking-[2.4px] whitespace-pre-wrap",
        [const .text("←  BACK TO FILM & VIDEO")],
      ),
      const span(
        classes: "text-muted text-[12px]/[15px] font-medium tracking-[2.4px]",
        [.text("01 / 06")],
      ),
    ],
  ),
);
