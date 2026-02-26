import 'package:flutter/material.dart';
import 'package:music_app/ui/screens/library/library_screen.dart';
import 'package:provider/provider.dart';

//
//  Launch the application with the given list of providers
//
void mainCommon(List<Provider> providers) {
  runApp(
    MultiProvider(
      providers: providers,
      child: MaterialApp(
        home: LibraryScreen(),
      ),
    )
    );
}
