import 'package:material_ui/material_ui.dart';

import '../models/tourist_destination.dart';
import '../theme/alterra_theme.dart';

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
    final isFavorited = destination.isFavorited;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return AnimatedContainer(
      duration: disableAnimations
          ? Duration.zero
          : const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      padding: const EdgeInsets.fromLTRB(4, 3, 12, 3),
      decoration: BoxDecoration(
        color: isFavorited ? AlterraColors.favoriteFill : AlterraColors.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: isFavorited
              ? AlterraColors.favoriteBorder
              : AlterraColors.borderSubtle,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            constraints: const BoxConstraints.tightFor(width: 34, height: 34),
            padding: EdgeInsets.zero,
            alignment: Alignment.center,
            icon: isFavorited
                ? const Icon(Icons.star)
                : const Icon(Icons.star_border),
            iconSize: 22,
            color: isFavorited
                ? AlterraColors.favoriteStar
                : AlterraColors.inkSecondary,
            onPressed: _toggleFavorite,
          ),
          const SizedBox(width: 2),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 16),
            child: Text(
              '${destination.favoriteCount}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: isFavorited
                    ? AlterraColors.botanical
                    : AlterraColors.inkSecondary,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
