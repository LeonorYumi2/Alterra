import 'dart:ui' as ui;

import 'package:alterra/data/tourist_destinations.dart';
import 'package:alterra/main.dart';
import 'package:alterra/widgets/alterra_headers.dart';
import 'package:alterra/widgets/destination_sections.dart';
import 'package:alterra/widgets/favorite_widget.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Displays the official lake layout', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await openDestination(tester, 'Oeschinen Lake Campground');

    final header = find.byType(AlterraDetailHeader);
    expect(header, findsOneWidget);
    expect(
      find.descendant(of: header, matching: find.text('alterra.')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: header, matching: find.text('01 / 11')),
      findsOneWidget,
    );
    expect(find.text('Flutter layout demo'), findsNothing);

    final scrollView = tester.widget<SingleChildScrollView>(
      find.byType(SingleChildScrollView),
    );
    expect(
      (scrollView.child! as Column).children,
      orderedEquals([
        isA<ImageSection>(),
        isA<TitleSection>(),
        isA<ButtonSection>(),
        isA<TextSection>(),
      ]),
    );

    final image = tester.widget<Image>(
      find.descendant(
        of: find.byType(ImageSection),
        matching: find.byType(Image),
      ),
    );
    expect(image.image, const AssetImage('images/lake.jpg'));
    expect(image.width, 600);
    expect(image.height, 240);
    expect(image.fit, BoxFit.cover);

    final title = find.byType(TitleSection);
    for (final label in [
      'Oeschinen Lake Campground',
      'Kandersteg, Switzerland',
    ]) {
      expect(
        find.descendant(of: title, matching: find.text(label)),
        findsOneWidget,
      );
    }
    final buttons = find.descendant(
      of: find.byType(ButtonSection),
      matching: find.byType(ButtonWithText),
    );
    expect(buttons, findsNWidgets(3));
    for (final (index, (label, icon)) in [
      ('LLAMAR', Icons.call),
      ('RUTA', Icons.near_me),
      ('COMPARTIR', Icons.share),
    ].indexed) {
      final button = buttons.at(index);
      expect(
        find.descendant(of: button, matching: find.text(label)),
        findsOneWidget,
      );
      expect(
        find.descendant(of: button, matching: find.byIcon(icon)),
        findsOneWidget,
      );
    }

    const description =
        'Lake Oeschinen lies at the foot of the Blüemlisalp in the '
        'Bernese Alps. Situated 1,578 meters above sea level, it '
        'is one of the larger Alpine Lakes. A gondola ride from '
        'Kandersteg, followed by a half-hour walk through pastures '
        'and pine forest, leads you to the lake, which warms to 20 '
        'degrees Celsius in the summer. Activities enjoyed here '
        'include rowing, and riding the summer toboggan run.';
    expect(
      find.descendant(
        of: find.byType(TextSection),
        matching: find.text(description),
      ),
      findsOneWidget,
    );
  });

  testWidgets('Toggles the lake favorite and count twice', (tester) async {
    await tester.pumpWidget(const MyApp());
    await openDestination(tester, 'Oeschinen Lake Campground');

    final favorite = find.descendant(
      of: find.byType(TitleSection),
      matching: find.byType(FavoriteWidget),
    );
    final button = find.descendant(
      of: favorite,
      matching: find.byType(IconButton),
    );
    final filledStar = find.descendant(
      of: button,
      matching: find.byIcon(Icons.star),
    );
    final outlinedStar = find.descendant(
      of: button,
      matching: find.byIcon(Icons.star_border),
    );
    final count41 = find.descendant(of: favorite, matching: find.text('41'));
    final count40 = find.descendant(of: favorite, matching: find.text('40'));

    expect(filledStar, findsOneWidget);
    expect(outlinedStar, findsNothing);
    expect(count41, findsOneWidget);
    expect(count40, findsNothing);

    await tester.tap(button);
    await tester.pump();

    expect(filledStar, findsNothing);
    expect(outlinedStar, findsOneWidget);
    expect(count41, findsNothing);
    expect(count40, findsOneWidget);

    await tester.tap(button);
    await tester.pump();

    expect(filledStar, findsOneWidget);
    expect(outlinedStar, findsNothing);
    expect(count41, findsOneWidget);
    expect(count40, findsNothing);
  });

  testWidgets('Lists and opens all eleven destinations', (tester) async {
    final destinations = createTouristDestinations();
    expect(
      destinations.map((destination) => destination.id).toSet(),
      hasLength(11),
    );
    expect(
      destinations.map((destination) => destination.image).toSet(),
      hasLength(11),
    );
    expect(destinations.map((destination) => destination.name), [
      'Oeschinen Lake Campground',
      'Parque Nacional Cotopaxi',
      'Laguna del Quilotoa',
      'Pailón del Diablo',
      'Centro Histórico de Quito',
      'Mitad del Mundo',
      'Mindo',
      'Centro Histórico de Cuenca',
      'Tortuga Bay',
      'Reserva de Producción de Fauna Chimborazo',
      'Parque Nacional Cajas',
    ]);

    await tester.pumpWidget(const MyApp());
    expect(find.text('El mundo por descubrir'), findsOneWidget);
    expect(find.text('alterra.'), findsOneWidget);
    expect(find.text('11 destinos'), findsOneWidget);
    expect(find.text('2 países'), findsOneWidget);
    expect(
      tester
          .widget<ListView>(find.byType(ListView))
          .childrenDelegate
          .estimatedChildCount,
      11,
    );

    for (final destination in destinations) {
      await openDestination(tester, destination.name);
      expect(find.text(destination.name), findsOneWidget);
      expect(find.text(destination.location), findsOneWidget);
      expect(find.text(destination.description), findsOneWidget);
      final image = tester.widget<Image>(
        find.descendant(
          of: find.byType(ImageSection),
          matching: find.byType(Image),
        ),
      );
      expect(image.image, AssetImage(destination.image));
      if (destination.id != 'oeschinen') {
        expectFavorite(Icons.star_border, '0');
      }

      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('El mundo por descubrir'), findsOneWidget);
    }
  });

  testWidgets('Keeps independent favorites when returning to details', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await openDestination(tester, 'Parque Nacional Cotopaxi');
    expectFavorite(Icons.star_border, '0');
    await tester.tap(
      find.descendant(
        of: find.byType(FavoriteWidget),
        matching: find.byType(IconButton),
      ),
    );
    await tester.pump();
    expectFavorite(Icons.star, '1');

    await tester.pageBack();
    await tester.pumpAndSettle();
    await openDestination(tester, 'Laguna del Quilotoa');
    expectFavorite(Icons.star_border, '0');
    await tester.pageBack();
    await tester.pumpAndSettle();

    await openDestination(tester, 'Oeschinen Lake Campground');
    expectFavorite(Icons.star, '41');
    await tester.pageBack();
    await tester.pumpAndSettle();

    await openDestination(tester, 'Parque Nacional Cotopaxi');
    expectFavorite(Icons.star, '1');
    await tester.tap(
      find.descendant(
        of: find.byType(FavoriteWidget),
        matching: find.byType(IconButton),
      ),
    );
    await tester.pump();
    expectFavorite(Icons.star_border, '0');
    await tester.pageBack();
    await tester.pumpAndSettle();
    await openDestination(tester, 'Parque Nacional Cotopaxi');
    expectFavorite(Icons.star_border, '0');
  });

  testWidgets('Loads and decodes every bundled destination photograph', (
    tester,
  ) async {
    await tester.runAsync(() async {
      for (final destination in createTouristDestinations()) {
        final data = await rootBundle.load(destination.image);
        final codec = await ui.instantiateImageCodec(
          data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
        );
        try {
          final frame = await codec.getNextFrame();
          try {
            expect(
              frame.image.width,
              greaterThan(0),
              reason: destination.image,
            );
            expect(
              frame.image.height,
              greaterThan(0),
              reason: destination.image,
            );
          } finally {
            frame.image.dispose();
          }
        } finally {
          codec.dispose();
        }
      }
    });
  });
}

Future<void> openDestination(WidgetTester tester, String name) async {
  final row = find.widgetWithText(ListTile, name);
  if (row.evaluate().isEmpty) {
    final list = tester.state<ScrollableState>(find.byType(Scrollable));
    list.position.jumpTo(list.position.minScrollExtent);
    await tester.pump();
  }
  await tester.scrollUntilVisible(row, 180);
  await tester.ensureVisible(row);
  await tester.pump();
  await tester.tap(row);
  await tester.pumpAndSettle();
}

void expectFavorite(IconData icon, String count) {
  final favorite = find.byType(FavoriteWidget);
  expect(
    find.descendant(of: favorite, matching: find.byIcon(icon)),
    findsOneWidget,
  );
  expect(
    find.descendant(of: favorite, matching: find.text(count)),
    findsOneWidget,
  );
}
