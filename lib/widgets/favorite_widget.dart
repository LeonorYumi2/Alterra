import 'package:material_ui/material_ui.dart';

import '../models/tourist_destination.dart';

class FavoriteWidget extends StatefulWidget {
  const FavoriteWidget({super.key, required this.destination});

  final TouristDestination destination;

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  void _toggleFavorite() {
    setState(widget.destination.toggleFavorite);
  }

  @override
  Widget build(BuildContext context) {
    final destination = widget.destination;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(0),
          child: IconButton(
            padding: const EdgeInsets.all(0),
            alignment: Alignment.center,
            icon: destination.isFavorited
                ? const Icon(Icons.star)
                : const Icon(Icons.star_border),
            color: Colors.red[500],
            onPressed: _toggleFavorite,
          ),
        ),
        SizedBox(
          width: 18,
          child: SizedBox(child: Text('${destination.favoriteCount}')),
        ),
      ],
    );
  }
}
