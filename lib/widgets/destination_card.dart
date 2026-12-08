import 'package:material_ui/material_ui.dart';

import '../models/tourist_destination.dart';
import '../theme/alterra_theme.dart';

/// Tarjeta fotográfica editorial para mostrar un destino en el catálogo.
class DestinationCard extends StatelessWidget {
  const DestinationCard({
    super.key,
    required this.destination,
    required this.index,
    required this.onTap,
  });

  final TouristDestination destination;
  final int index;
  final VoidCallback onTap;

  String get _indexLabel => (index + 1).toString().padLeft(2, '0');

  String get _countryLabel {
    final raw = destination.location.split(',').last.trim().toLowerCase();
    return switch (raw) {
      'switzerland' => 'SUIZA',
      'ecuador' => 'ECUADOR',
      _ => raw.toUpperCase(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final isFeatured = index == 0;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: AlterraColors.shadowSubtle,
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: AlterraColors.surface,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(color: AlterraColors.borderSubtle),
              ),
              child: InkWell(
                onTap: onTap,
                child: isFeatured
                    ? _buildFeaturedLayout(context)
                    : _buildEditorialRowLayout(context),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturedLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 204,
          child: _PhotoFrame(destination: destination, indexLabel: _indexLabel),
        ),
        _DestinationListTile(
          destination: destination,
          countryLabel: _countryLabel,
          onTap: onTap,
          isFeatured: true,
        ),
      ],
    );
  }

  Widget _buildEditorialRowLayout(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 160),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 5,
              child: _PhotoFrame(
                destination: destination,
                indexLabel: _indexLabel,
              ),
            ),
            Expanded(
              flex: 6,
              child: Center(
                child: _DestinationListTile(
                  destination: destination,
                  countryLabel: _countryLabel,
                  onTap: onTap,
                  isFeatured: false,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PhotoFrame extends StatelessWidget {
  const _PhotoFrame({required this.destination, required this.indexLabel});

  final TouristDestination destination;
  final String indexLabel;

  @override
  Widget build(BuildContext context) {
    final isFavorited = destination.isFavorited;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: HeroMode(
            enabled: !disableAnimations,
            child: Hero(
              tag: 'destination-photo-${destination.image}',
              child: Image.asset(destination.image, fit: BoxFit.cover),
            ),
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.24),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.34),
                  ],
                  stops: const [0.0, 0.45, 1.0],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 10,
          left: 10,
          child: IgnorePointer(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xBA233930),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                indexLabel,
                style: const TextStyle(
                  color: AlterraColors.limestone,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 10,
          left: 10,
          child: IgnorePointer(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: isFavorited
                    ? AlterraColors.favoriteFill
                    : const Color(0xBA233930),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isFavorited
                      ? AlterraColors.favoriteBorder
                      : Colors.white.withValues(alpha: 0.24),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isFavorited ? Icons.star : Icons.star_border,
                    size: 14,
                    color: isFavorited
                        ? AlterraColors.favoriteStar
                        : AlterraColors.limestone,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${destination.favoriteCount}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: isFavorited
                          ? AlterraColors.botanical
                          : AlterraColors.limestone,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _DestinationListTile extends StatelessWidget {
  const _DestinationListTile({
    required this.destination,
    required this.countryLabel,
    required this.onTap,
    required this.isFeatured,
  });

  final TouristDestination destination;
  final String countryLabel;
  final VoidCallback onTap;
  final bool isFeatured;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      key: ValueKey(destination.id),
      onTap: onTap,
      contentPadding: EdgeInsets.fromLTRB(
        isFeatured ? 18 : 16,
        isFeatured ? 12 : 10,
        14,
        isFeatured ? 14 : 10,
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            countryLabel,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
              color: AlterraColors.clayText,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            destination.name,
            maxLines: isFeatured ? 2 : 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: isFeatured ? 20 : 17,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.25,
              height: 1.2,
              color: AlterraColors.botanical,
            ),
          ),
        ],
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 1),
              child: Icon(
                Icons.place_rounded,
                size: 14,
                color: AlterraColors.clay,
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                destination.location,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  height: 1.3,
                  color: AlterraColors.inkSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
      trailing: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: AlterraColors.mist,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AlterraColors.borderSubtle),
        ),
        child: const Icon(
          Icons.arrow_forward_rounded,
          size: 17,
          color: AlterraColors.botanical,
        ),
      ),
    );
  }
}
