import 'package:alterra/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Displays the official lake layout', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final appBar = find.byType(AppBar);
    expect(
      find.descendant(of: appBar, matching: find.text('Flutter layout demo')),
      findsOneWidget,
    );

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
      ('CALL', Icons.call),
      ('ROUTE', Icons.near_me),
      ('SHARE', Icons.share),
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
}
