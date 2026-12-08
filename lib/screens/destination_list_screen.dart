import 'package:material_ui/material_ui.dart';

import '../data/tourist_destinations.dart';
import 'destination_detail_screen.dart';

class DestinationListScreen extends StatefulWidget {
  const DestinationListScreen({super.key});

  @override
  State<DestinationListScreen> createState() => _DestinationListScreenState();
}

class _DestinationListScreenState extends State<DestinationListScreen> {
  final _destinations = createTouristDestinations();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Destinos turísticos')),
      body: ListView.builder(
        itemCount: _destinations.length,
        itemBuilder: (context, index) {
          final destination = _destinations[index];
          return ListTile(
            key: ValueKey(destination.id),
            title: Text(destination.name),
            subtitle: Text(destination.location),
            onTap: () {
              Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      DestinationDetailScreen(destination: destination),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
