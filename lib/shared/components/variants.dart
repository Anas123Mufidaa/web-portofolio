import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// The compact frames also change copy and element order.
Component variants({required Component mobile, required Component desktop}) =>
    Component.fragment([
      div(classes: 'wide:hidden', [mobile]),
      div(classes: 'hidden wide:block', [desktop]),
    ]);
