import 'package:current/data/notifiers.dart';
import 'package:current/views/pages/archive_page.dart';
import 'package:current/views/pages/home_page.dart';
import 'package:current/views/pages/schedule_page.dart';
import 'package:current/widgets/global_app_bar.dart';
import 'package:current/widgets/global_drawer.dart';
import 'package:current/widgets/navbar_widget.dart';
import 'package:flutter/material.dart';

List<Widget> pages = [
  SchedulePage(),
  HomePage(),
  ArchivePage()
];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GlobalAppBar(),
      drawer: GlobalDrawer(),
      bottomNavigationBar: NavbarWidget(),
      body: ValueListenableBuilder(valueListenable: selectedPageNotifier, builder: (context, currentPage, child) {
        return pages.elementAt(currentPage);
      },),
    );
  }
}