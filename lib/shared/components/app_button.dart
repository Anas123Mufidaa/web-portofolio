import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

const unavailable = {'title': 'Not yet available', 'aria-disabled': 'true'};

Component action(
  String? href,
  String classes,
  List<Component> children, {
  String? label,
}) {
  if (href == null) {
    return button(
      classes: classes,
      disabled: true,
      attributes: {...unavailable, 'aria-label': ?label},
      children,
    );
  }
  return a(
    href: href,
    classes: classes,
    attributes: label == null ? null : {'aria-label': label},
    children,
  );
}
