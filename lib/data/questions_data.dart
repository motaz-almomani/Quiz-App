import '../models/question_model.dart';

final List<Question> questions = [
  Question(
    text: 'What is the output of 2 + 2 in Dart?',
    options: ['22', '4', '2+2', 'Error'],
    correctIndex: 1,
  ),
  Question(
    text: 'Which keyword is used to declare a constant variable in Dart?',
    options: ['final', 'const', 'var', 'let'],
    correctIndex: 1,
  ),
  Question(
    text: 'Which widget is used for building Material Design apps?',
    options: ['CupertinoApp', 'MaterialApp', 'WidgetApp', 'AppRoot'],
    correctIndex: 1,
  ),
  Question(
    text: 'What does setState do in Flutter?',
    options: [
      'Creates a new widget tree file',
      'Updates state and rebuilds the UI',
      'Stops the app',
      'Deletes cache'
    ],
    correctIndex: 1,
  ),
  Question(
    text: 'Which widget arranges children vertically?',
    options: ['Row', 'Stack', 'Column', 'Wrap'],
    correctIndex: 2,
  ),
  Question(
    text: 'Which file is the entry point of a Flutter app?',
    options: ['app.dart', 'index.dart', 'main.dart', 'start.dart'],
    correctIndex: 2,
  ),
  Question(
    text: 'Which command fetches packages in Flutter?',
    options: ['flutter get', 'flutter pub get', 'flutter packages', 'pub install'],
    correctIndex: 1,
  ),
  Question(
    text: 'What is a StatefulWidget used for?',
    options: [
      'UI that never changes',
      'UI that depends on state changes',
      'Only for animations',
      'Only for networking'
    ],
    correctIndex: 1,
  ),
  Question(
    text: 'Which operator checks equality in Dart?',
    options: ['=', '==', '===', '!=!='],
    correctIndex: 1,
  ),
  Question(
    text: 'What is the correct type for a list of strings in Dart?',
    options: ['List<String>', 'String<List>', 'Array<String>', 'Strings[]'],
    correctIndex: 0,
  ),
  Question(
    text: 'Which widget provides a page structure with AppBar and body?',
    options: ['Scaffold', 'Container', 'Center', 'Padding'],
    correctIndex: 0,
  ),
  Question(
    text: 'Navigation between screens in Flutter is commonly done using:',
    options: ['Navigator', 'RouterOnly', 'ScreenManager', 'PageStacker'],
    correctIndex: 0,
  ),
  Question(
    text: 'What does hot reload do?',
    options: [
      'Reinstalls the app',
      'Restarts the device',
      'Updates code changes without losing state',
      'Deletes build folder'
    ],
    correctIndex: 2,
  ),
  Question(
    text: 'Which widget adds empty space with a fixed height/width?',
    options: ['Spacer', 'SizedBox', 'Gapper', 'EmptyBox'],
    correctIndex: 1,
  ),
  Question(
    text: 'Where do you usually define app dependencies?',
    options: ['build.gradle', 'pubspec.yaml', 'settings.json', 'manifest.xml'],
    correctIndex: 1,
  ),
  Question(
    text: 'Which method is called when a StatefulWidget is first created?',
    options: ['build()', 'initState()', 'dispose()', 'createState()'],
    correctIndex: 1,
  ),
  Question(
    text: 'What does “null safety” mean in Dart?',
    options: [
      'Variables can never be null',
      'Null is always allowed',
      'Null must be handled explicitly',
      'Null removes type checking'
    ],
    correctIndex: 2,
  ),
  Question(
    text: 'Which widget centers its child?',
    options: ['Align', 'Center', 'Middle', 'Positioned'],
    correctIndex: 1,
  ),
  Question(
    text: 'Which one is NOT a Flutter layout widget?',
    options: ['Row', 'Column', 'Stack', 'Http'],
    correctIndex: 3,
  ),
  Question(
    text: 'What is the correct way to start a Flutter app?',
    options: ['runApp()', 'startApp()', 'initApp()', 'launchApp()'],
    correctIndex: 0,
  ),
];
