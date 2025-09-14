import "package:explorer/explorer.dart";
import "package:explorer/quick_access.dart";
import "package:flutter/material.dart";
import "package:window_manager/window_manager.dart";

///Home page
class Home extends StatefulWidget {
  ///
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with WindowListener {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Colors.transparent,

      body: const Column(
        children: [
          Expanded(
            child: Row(
              children: [
                SizedBox(width: 200, child: QuickAccess()),
                Expanded(child: Explorer()),
              ],
            ),
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
