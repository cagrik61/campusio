import 'package:flutter_test/flutter_test.dart';

import 'package:campusio/main.dart';

void main() {
  testWidgets('giriş ekranı açılıyor', (tester) async {
    await tester.pumpWidget(const CampusApp());
    expect(find.text('CampusIO'), findsOneWidget);
    expect(find.text('Giriş Yap'), findsOneWidget);
  });

  testWidgets('yanlış şifrede hata mesajı çıkıyor', (tester) async {
    await tester.pumpWidget(const CampusApp());
    await tester.tap(find.text('Giriş Yap'));
    await tester.pump();
    expect(find.text('E-posta veya şifre hatalı!'), findsOneWidget);
  });
}
