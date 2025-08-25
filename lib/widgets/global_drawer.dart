import 'package:current/data/constants.dart';
import 'package:current/data/notifiers.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GlobalDrawer extends StatelessWidget {
  const GlobalDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.end, 
                  children: [
                    ValueListenableBuilder(valueListenable: displayModeNotifier, builder: (context, displayMode, child) {
                      return IconButton(onPressed: () async{
                        final SharedPreferences prefs = await SharedPreferences.getInstance();
                        await prefs.setBool(KConstants.isDarkKey, !displayMode);
                        displayModeNotifier.value = !displayModeNotifier.value;
                      }, icon: Icon(displayMode ? Icons.light_mode : Icons.dark_mode));
                    },)
                  ],),
              ...List.generate(7, (index) {
                return ListTile(title: Text('Placeholder'), leading: Icon(Icons.logout_outlined),);
              },)
            ],
          ),
        ),
      ),
    );
  }
}