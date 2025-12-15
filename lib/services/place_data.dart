import 'package:travel_app/models/place_model.dart';

class PlaceData {
  final place1 =
      'https://images.pexels.com/photos/30352309/pexels-photo-30352309/free-photo-of-majestic-mount-fuji-framed-by-autumn-leaves.jpeg';
  final place2 =
      'https://images.pexels.com/photos/6983524/pexels-photo-6983524.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500';
  final place3 =
      'https://images.pexels.com/photos/14616362/pexels-photo-14616362.jpeg';
  final place4 =
      'https://www.muchbetteradventures.com/magazine/content/images/2023/06/sigiriya.jpg';

  List<PlaceModel> getPlaceData() {
    List<PlaceModel> places = [
      PlaceModel(
        locationUrl: place2,
        placeName: 'Eiffel Tower ',
        country: 'Paris',
        country2: 'Paris, France',
        rateCount: "4.1",
      ),
      PlaceModel(
        locationUrl: place4,
        placeName: 'Sigiriya Rock',
        country: 'Sri Lanka',
        country2: 'Sri Lanka, Matale',
        rateCount: "2.5",
      ),
      PlaceModel(
        locationUrl: place1,
        placeName: 'Mount Fuji',
        country: 'Tokyo',
        country2: 'Tokyo, Japan',
        rateCount: "4.8",
      ),

      PlaceModel(
        locationUrl: place3,
        placeName: 'Statue Liberty',
        country: 'USA',
        country2: 'USA, NY',
        rateCount: "3.9",
      ),
    ];
    return places;
  }
}
