import 'package:flutter/material.dart';
/*

the purpose of this syntax is to import the flutter material design.
- it is a material design library.
- composed of widgets and tools for building a material design based on the UI by the google design system.
- when we say import, it is a dart keyword to include the external libraries.

'package:flutter/material.dart'
- this syntax refers to the material design package.
- it also include w/ flutter, containing widgets.
- this whole package is essential for building flutter apps w/ a standard UI.

 */

void main() {
  runApp(const MyApp()); // MyApp is a widget app in dart
}

/*

this syntax is the entry point of the flutter app.

void main() - it is a main function and the starting point of any dart program.
runApp() - is a flutter function that initialize the app and attach the root widget (myApp) to the screen.
const MyApp() - it creates an instance of the MyApp class. We marked as a constant.

*/

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override // it indicates this method override the "build" method from the StatelessWidget.
  Widget build(BuildContext context) {
    return MaterialApp(

      title: 'Evangelista',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ), // for ThemeData
      home: const MyHomePage(),
    ); // for MaterialApp
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('Project')
      ), // for AppBar
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://m.media-amazon.com/images/I/71IwInF3J-L._AC_UF1000,1000_QL80_.jpg',
              width: 350,
              height: 350,
            ), // for Image.network
            const Text (
              'Act-Age',
              style: TextStyle(fontSize: 36),
            ), // for Text
            const Text (
              'Sypnosis',
              style: TextStyle(fontSize: 20),
            ),
            const Text (
              'This is the story of Kei Yonagi. She comes from a poor family. \n Her father ran out on her and her two younger siblings, leaving her to fend for the family herself after their mothers death.\n When the opportunity comes to chase her dream of becoming an actress, Yonagi jumps at the chance.\n Catching the eye of Director Sumiji Kuroyama, Yonagis opportunity to shine has come. \n However, Yonagis talent for acting comes from her extreme and innate ability for Method Acting, one that various individuals note as potentially self-destructive.',
                style: TextStyle(fontSize: 14),
              textAlign: TextAlign.center,
            )
          ], // children
        ), // for Column
      ), // for Center
    ); // for Scaffold

  }

}

/*
This syntax is defined as a root widget or the main container.

class MyApp - it declares a custom class that extends StatelessWidget().
StatelessWidget - it is a flutter base class for widgets that doesn't change or don't change state, which means it is static.
const MyApp({super.key}) - it is a constructor w/ super.key. passing an optional "key" parameter to the parent which is the StatelessWidget
keys - are used to identify the widgets uniquely.
const - also ensure that the constructor creates an immutable instance.

widget
- is a core building block in which every button, text, colors, that can also set as widget.
- every material component, every button, is what you call a widget.

---------------------------------------------------------------------------------------------------------------------------------------------------

Widget build(BuildContext context) - this syntax provide contextual information about the widgets' positions in the widget tree (including what colors, nav, text, etc).
MaterialApp - is a flutter widget that sets up the apps core structure. including navigation, theme, homescreen, etc.
title: 'Hello Flutter' - it sets the app title. a title that is visible on the device switcher or task switcher.
theme: ThemeData(primarySwatch: Colors.blue,) - it defines the apps' visual theme w/ a color blue as a primary color.
home: const MyHomePage() - this syntax sets the home screen to an instance of the homepage widget.
 */

