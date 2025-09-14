import "dart:io";

import "package:flutter/material.dart";

///Widget which shows the file explorer
class Explorer extends StatefulWidget {
  ///
  const Explorer({super.key});

  @override
  State<Explorer> createState() => _ExplorerState();
}

///[ExplorerElement] represent the object which holds the [path], [type],
///[size], [modified] data about each element found by explorer
class ExplorerElement {
  ///Requires [path], [type], [size], [modified], of the element
  ExplorerElement({
    required this.path,
    required this.type,
    required this.size,
    required this.modified,
  });

  ///The full path of the element
  final String path;

  ///The full size in bytes of the element
  final int size;

  ///[type]
  final int type;

  ///[modified] represent the last modified Date and time of the element
  final DateTime modified;
}

class _ExplorerState extends State<Explorer> {
  late Future<List<ExplorerElement>> _future;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("File Explorer - /")),
      body: FutureBuilder(
        future: _future,
        builder:
            (context, s) =>
                s.hasError
                    ? Text(s.error.toString())
                    : !s.hasData
                    ? const CircularProgressIndicator()
                    : ListView.builder(
                      itemCount: s.data!.length,
                      itemBuilder:
                          (context, i) => ListTile(
                            title: Text(s.data![i].path),
                            leading: Icon(switch (s.data![i].type) {
                              FileSystemEntityType.directory => Icons.folder,
                              _ => Icons.file_copy_outlined,
                            }),
                            onTap: () => _init(s.data![i].path),
                          ),
                    ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _init();
  }

  void _init([String path = "/"]) {
    setState(() {
      // _future = ExplorerElement.readLocation(path);
    });
  }
}
