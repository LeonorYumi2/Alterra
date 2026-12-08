import 'package:material_ui/material_ui.dart';

import '../models/tourist_destination.dart';
import '../widgets/destination_sections.dart';

class DestinationDetailScreen extends StatelessWidget {
  const DestinationDetailScreen({super.key, required this.destination});

  final TouristDestination destination;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter layout demo')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ImageSection(image: destination.image),
            TitleSection(destination: destination),
            const ButtonSection(),
            TextSection(description: destination.description),
          ],
        ),
      ),
    );
  }
}
