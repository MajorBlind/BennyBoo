import 'package:benny_boo/app/app_page.dart';
import 'package:benny_boo/app/selected_page_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('select changes the open page', () {
    final container = ProviderContainer.test();

    // 1. Expect the page to start as home.
    expect(container.read(selectedPageProvider), AppPage.home);
    // 2. Select tank.
    container.read(selectedPageProvider.notifier).select(AppPage.tank);
    // 3. Expect the page to now be tank.
    expect(container.read(selectedPageProvider), AppPage.tank);
  });
}