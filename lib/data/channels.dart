import '../models/channel.dart';

const String _base = 'http://10.91.91.91';
const String _img = '$_base/images';
const String _stream = '$_base:8080';

final List<Channel> kChannels = [
  // BANGLA
  Channel(name: 'JAMUNA TV', url: '$_stream/01/index.m3u8', logo: '$_img/jamunatv.jpg', category: 'Bangla'),
  Channel(name: 'GAZI TV', url: '$_stream/11/index.m3u8', logo: '$_img/gazi.jpg', category: 'Bangla'),
  Channel(name: 'DURONTO TV HD', url: '$_stream/37/index.m3u8', logo: '$_img/duronto.jpg', category: 'Bangla'),
  Channel(name: 'DEEPTO TV HD', url: '$_stream/40/index.m3u8', logo: '$_img/deeptotv.jpg', category: 'Bangla'),
  Channel(name: 'CHANNEL 24', url: '$_stream/02/index.m3u8', logo: '$_img/ch24.jpg', category: 'News'),
  Channel(name: 'SOMOY TV', url: '$_stream/03/index.m3u8', logo: '$_img/somoy.jpg', category: 'News'),
  Channel(name: 'NTV', url: '$_stream/04/index.m3u8', logo: '$_img/ntv.jpg', category: 'Bangla'),
  Channel(name: 'CHANNEL I', url: '$_stream/05/index.m3u8', logo: '$_img/channeli.jpg', category: 'Bangla'),
  Channel(name: 'ATN BANGLA', url: '$_stream/06/index.m3u8', logo: '$_img/atn.jpg', category: 'Bangla'),
  Channel(name: 'RTV', url: '$_stream/07/index.m3u8', logo: '$_img/rtv.jpg', category: 'Bangla'),
  Channel(name: 'BTV', url: '$_stream/08/index.m3u8', logo: '$_img/btv.jpg', category: 'Bangla'),
  Channel(name: 'MAASRANGA', url: '$_stream/09/index.m3u8', logo: '$_img/maasranga.jpg', category: 'Bangla'),
  Channel(name: 'EKHON TV', url: '$_stream/10/index.m3u8', logo: '$_img/ekhon.jpg', category: 'News'),
  // SPORTS
  Channel(name: 'T SPORTS', url: '$_stream/20/index.m3u8', logo: '$_img/tsports.jpg', category: 'Sports'),
  Channel(name: 'STAR SPORTS 1', url: '$_stream/21/index.m3u8', logo: '$_img/ss1.jpg', category: 'Sports'),
  Channel(name: 'STAR SPORTS 2', url: '$_stream/22/index.m3u8', logo: '$_img/ss2.jpg', category: 'Sports'),
  Channel(name: 'SONY SPORTS', url: '$_stream/23/index.m3u8', logo: '$_img/sony.jpg', category: 'Sports'),
  Channel(name: 'PTV SPORTS', url: '$_stream/24/index.m3u8', logo: '$_img/ptv.jpg', category: 'Sports'),
  // ENTERTAINMENT
  Channel(name: 'STAR PLUS', url: '$_stream/30/index.m3u8', logo: '$_img/starplus.jpg', category: 'Entertainment'),
  Channel(name: 'COLORS', url: '$_stream/31/index.m3u8', logo: '$_img/colors.jpg', category: 'Entertainment'),
  Channel(name: 'ZEE TV', url: '$_stream/32/index.m3u8', logo: '$_img/zee.jpg', category: 'Entertainment'),
  Channel(name: 'SONY TV', url: '$_stream/33/index.m3u8', logo: '$_img/sonytv.jpg', category: 'Entertainment'),
  Channel(name: 'STAR JALSHA', url: '$_stream/34/index.m3u8', logo: '$_img/jalsha.jpg', category: 'Entertainment'),
  Channel(name: 'ZEE BANGLA', url: '$_stream/35/index.m3u8', logo: '$_img/zeebangla.jpg', category: 'Entertainment'),
  // KIDS & DOCS
  Channel(name: 'NICK JR', url: '$_stream/36/index.m3u8', logo: '$_img/nickjr.jpg', category: 'Kids'),
  Channel(name: 'CARTOON NETWORK', url: '$_stream/39/index.m3u8', logo: '$_img/cartoonnetwork.jpg', category: 'Kids'),
  Channel(name: 'DISCOVERY', url: '$_stream/42/index.m3u8', logo: '$_img/discovery.jpg', category: 'Docs'),
  Channel(name: 'ANIMAL PLANET HD', url: '$_stream/45/index.m3u8', logo: '$_img/animal.jpg', category: 'Docs'),
];
