import 'package:get/get.dart';

class Destination {
  final String name;
  final String location;
  final String image;
  final double price;
  final double rating;
  final String? address;

  Destination({
    required this.name,
    required this.location,
    required this.image,
    required this.price,
    required this.rating,
    this.address,
  });
}

class HomeController extends GetxController {
  final count = 0.obs;
  final selectedIndex = 0.obs;

  final recommended = <Destination>[
    Destination(
      name: 'Arab',
      location: 'Dubai',
      image: 'assets/images/egypt-pyramids.jpg',
      price: 0,
      rating: 5,
    ),
    Destination(
      name: 'America',
      location: 'Los Angeles',
      image: 'assets/images/egypt-pyramids.jpg',
      price: 0,
      rating: 5,
    ),
    Destination(
      name: 'Turkey',
      location: 'Istanbul',
      image: 'assets/images/egypt-pyramids.jpg',
      price: 0,
      rating: 5,
    ),
  ].obs;

  final popular = <Destination>[
    Destination(
      name: 'Japan',
      location: 'Tokyo',
      image: 'assets/images/egypt-pyramids.jpg',
      price: 0,
      rating: 5,
    ),
    Destination(
      name: 'France',
      location: 'Paris',
      image: 'assets/images/egypt-pyramids.jpg',
      price: 0,
      rating: 5,
    ),
  ].obs;

  final bestDeals = <Destination>[
    Destination(
      name: 'Hotel Burj Al Arab',
      location: 'Dubai - Uni Emirat Arab',
      image: 'assets/images/egypt-pyramids.jpg',
      price: 9999999,
      rating: 7,
      address: 'Umm Suqeim 3',
    ),
    Destination(
      name: 'Union Station Hotel',
      location: 'St. Louis, MO 63103, Amerika Serikat',
      image: 'assets/images/egypt-pyramids.jpg',
      price: 285,
      rating: 4,
      address: '1820 Market St',
    ),
    Destination(
      name: 'Mandarin Oriental',
      location: 'Khwaeng Bang Rak, Bang Rak, Bangkok 10500, Thailand',
      image: 'assets/images/egypt-pyramids.jpg',
      price: 499,
      rating: 5,
      address: '48 Oriental Ave',
    ),
  ].obs;

  void increment() => count.value++;
  void changeTabIndex(int index) => selectedIndex.value = index;
}
