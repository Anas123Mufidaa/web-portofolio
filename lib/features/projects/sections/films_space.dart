import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:web_portfolio/shared/components/variants.dart';

Component filmsSpace() => variants(
  mobile: const div(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col min-h-[80px]",
    [],
  ),
  desktop: const div(
    classes: "w-full mx-auto max-w-[1440px] flex flex-col min-h-[140px]",
    [],
  ),
);
