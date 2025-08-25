import 'package:current/data/notifiers.dart';
import 'package:flutter/material.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(valueListenable: selectedPageNotifier, builder: (context, selectedPage, child) {
      return NavigationBar(
          destinations: [
            NavigationDestination(icon: Icon(selectedPageNotifier.value == 0 ? Icons.calendar_month_rounded : Icons.calendar_month_outlined), label: 'schedule'),
            NavigationDestination(icon: Icon(selectedPageNotifier.value == 1 ? Icons.home_sharp : Icons.home_outlined), label: 'home'),
            NavigationDestination(icon: Icon(selectedPageNotifier.value == 2 ? Icons.archive_rounded : Icons.archive_outlined), label: 'archive')
          ],
          onDestinationSelected: (value) {
            selectedPageNotifier.value = value;
          },
          selectedIndex: selectedPage,
        );
    },);  }
}