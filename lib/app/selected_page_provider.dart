import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_page.dart';

/// Holds the page that is currently open.
class SelectedPageNotifier extends Notifier<AppPage> {
  @override
  AppPage build() => AppPage.home;

  void select(AppPage page) {
    state = page;
  }
}

final selectedPageProvider = NotifierProvider<SelectedPageNotifier, AppPage>(
  SelectedPageNotifier.new,
);
