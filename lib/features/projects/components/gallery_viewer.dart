import 'package:web/web.dart';

/// Ordinary image links remain usable in the static document.
void enableGallery() {
  if (document.querySelector('.gallery-photo') == null) return;
  final viewer = HTMLDialogElement()..className = 'viewer';
  final image = HTMLImageElement();
  final close = HTMLButtonElement()
    ..textContent = '✕'
    ..setAttribute('aria-label', 'Close photo');
  viewer
    ..appendChild(image)
    ..appendChild(close);
  document.body!.appendChild(viewer);
  viewer.onClick.listen((_) => viewer.close());
  document.body!.onClick.listen((event) {
    if (event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) {
      return;
    }
    final link = (event.target as Element).closest('.gallery-photo');
    if (link == null) return;
    event.preventDefault();
    image
      ..src = link.getAttribute('href')!
      ..alt = link.querySelector('img')!.getAttribute('alt') ?? '';
    viewer.setAttribute('aria-label', image.alt);
    viewer.showModal();
  });
}
