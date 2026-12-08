import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/tourist_destinations.dart';
import '../models/tourist_destination.dart';
import '../theme/alterra_theme.dart';
import '../widgets/alterra_headers.dart';
import '../widgets/destination_card.dart';
import 'destination_detail_screen.dart';

class DestinationListScreen extends StatefulWidget {
  const DestinationListScreen({super.key});

  @override
  State<DestinationListScreen> createState() => _DestinationListScreenState();
}

class _DestinationListScreenState extends State<DestinationListScreen> {
  final _destinations = createTouristDestinations();

  int get _countryCount => _destinations
      .map((destination) => destination.location.split(',').last.trim())
      .toSet()
      .length;

  Future<void> _openDestination(
    TouristDestination destination,
    int index,
  ) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => DestinationDetailScreen(
          destination: destination,
          collectionIndex: index + 1,
          collectionTotal: _destinations.length,
        ),
      ),
    );
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AlterraTheme.systemOverlayStyle,
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AlterraCatalogHeader(
              destinationCount: _destinations.length,
              countryCount: _countryCount,
            ),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.only(top: 16, bottom: 24 + bottomInset),
                itemCount: _destinations.length,
                itemBuilder: (context, index) {
                  final destination = _destinations[index];
                  return DestinationCard(
                    destination: destination,
                    index: index,
                    onTap: () => _openDestination(destination, index),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
