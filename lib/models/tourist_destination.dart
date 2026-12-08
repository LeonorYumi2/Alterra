class TouristDestination {
  TouristDestination({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.image,
    this._isFavorited = false,
    this._otherFavoriteCount = 0,
  });

  final String id;
  final String name;
  final String location;
  final String description;
  final String image;
  final int _otherFavoriteCount;
  bool _isFavorited;

  bool get isFavorited => _isFavorited;
  int get favoriteCount => _otherFavoriteCount + (_isFavorited ? 1 : 0);

  void toggleFavorite() {
    _isFavorited = !_isFavorited;
  }
}
