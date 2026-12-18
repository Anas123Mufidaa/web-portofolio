const siteName = 'Faris Anugrah';
const siteDescription =
    'Filmmaker and photographer based in Yogyakarta, Indonesia. Film, music videos, band photography and live events.';

String? productionOrigin(String? value) {
  if (value == null || value.trim().isEmpty) return null;
  final uri = Uri.parse(value.trim());
  if (uri.scheme != 'https' ||
      uri.host.isEmpty ||
      uri.userInfo.isNotEmpty ||
      uri.hasQuery ||
      uri.hasFragment ||
      !['', '/'].contains(uri.path)) {
    throw const FormatException('SITE_URL must be an HTTPS origin');
  }
  return uri.origin;
}
