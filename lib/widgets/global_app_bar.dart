import 'package:current/data/constants.dart';
import 'package:flutter/material.dart';

class GlobalAppBar extends StatefulWidget implements PreferredSizeWidget {
  const GlobalAppBar({super.key});

  @override
  State<GlobalAppBar> createState() => _GlobalAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _GlobalAppBarState extends State<GlobalAppBar> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, right: 15.0),
      child: AppBar(
        title: Text('CRNT', style: KStyles.appTitle,),
        centerTitle: true,
        //backgroundColor: Theme.of(context).colorScheme.primary,
        actions: [
          IconButton(onPressed: () {
            print('Settings button');
          }, icon: Icon(Icons.settings))
        ],
      ),
    );
  }
}