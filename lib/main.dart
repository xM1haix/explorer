import "package:explorer/home.dart";
import "package:flutter/material.dart";
import "package:multi_window/multi_window.dart";
import "package:window_manager/window_manager.dart";

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await windowManager.ensureInitialized();

  await windowManager.waitUntilReadyToShow(const WindowOptions(), () async {
    await windowManager.show();
    await windowManager.focus();
  });

  MultiWindow.init([]);
  runApp(const FileExplorerApp());
}

///Main skelethon of the app
class FileExplorerApp extends StatelessWidget {
  ///
  const FileExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(),
      darkTheme: ThemeData.dark(),

      home: const Home(),
    );
  }
}
