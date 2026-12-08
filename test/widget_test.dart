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
      '41',
    ]) {
      expect(
        find.descendant(of: title, matching: find.text(label)),
        findsOneWidget,
      );
    }
    expect(
      find.descendant(of: title, matching: find.byIcon(Icons.star)),
      findsOneWidget,
    );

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
}
