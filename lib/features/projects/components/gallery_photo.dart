import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../shared/components/photo.dart';

const _smallOnly = {
  'orchestra',
  'arena',
  'band_silhouettes',
  'purple_stage',
  'crowd_surfing',
};
const _captions = {
  'drummer': 'A drummer looking out across the stage',
  'bass_player': 'A bass player performing beside a guitarist',
  'band_silhouettes': 'Band silhouetted against bright backlighting',
  'arena': 'Blue spotlights above the concert audience',
  'fan_at_sunset': 'A fan with arms raised in golden stage light',
  'blue_stage': 'Band performing under blue spotlights',
  'guitarist': 'Guitarist raising a hand through stage smoke',
  'red_concert': 'Audience surrounding a performer in red light',
  'orchestra': 'Orchestra playing behind music stands',
  'festival_audience': 'Aerial view of the festival crowd',
  'cheering_fans': 'Fans cheering near the front of the stage',
  'confetti': 'Confetti falling over the audience',
  'sunset_stage': 'Golden beams of light over the stage',
  'crowd_surfing': 'A concertgoer crowd surfing outdoors',
  'purple_stage': 'Purple stage lights over raised hands',
  'night_crowd': 'Crowd facing a bright outdoor stage at night',
  'color_festival': 'Colored powder above an outdoor festival',
};

Component galleryPhoto(String name, String height) {
  final small = _smallOnly.contains(name);
  return a(
    href: '/assets/images/$name${small ? "_sm" : ""}.webp',
    classes: 'gallery-photo block w-full',
    [
      photo(
        name,
        alt: _captions[name]!,
        smallOnly: small,
        classes: 'object-cover w-full min-w-0 $height',
        sizes: '(min-width: 1024px) 50vw, 100vw',
      ),
    ],
  );
}
