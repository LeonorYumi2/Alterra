import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/tourist_destinations.dart';
import '../models/tourist_destination.dart';
import '../theme/alterra_theme.dart';
import '../widgets/alterra_headers.dart';
import '../widgets/destination_sections.dart';

class DestinationDetailScreen extends StatelessWidget {
  const DestinationDetailScreen({
    super.key,
    required this.destination,
    this.collectionIndex,
    this.collectionTotal,
  });

  final TouristDestination destination;
  final int? collectionIndex;
  final int? collectionTotal;

  @override
  Widget build(BuildContext context) {
    final destinations = createTouristDestinations();
    final resolvedTotal = collectionTotal ?? destinations.length;
    final resolvedIndex =
        collectionIndex ??
        (destinations.indexWhere((item) => item.id == destination.id) + 1)
            .clamp(1, resolvedTotal);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AlterraTheme.systemOverlayStyle,
      child: Scaffold(
        body: Column(
          children: [
            AlterraDetailHeader(index: resolvedIndex, total: resolvedTotal),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(bottom: 32 + bottomInset),
                child: Column(
                  children: [
                    ImageSection(image: destination.image),
                    TitleSection(destination: destination),
                    const ButtonSection(),
                    TextSection(description: destination.description),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
