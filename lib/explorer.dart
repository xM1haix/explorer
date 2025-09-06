import 'dart:io';

import 'package:flutter/material.dart';

class Explorer extends StatefulWidget {
  const Explorer({super.key});

  @override
  State<Explorer> createState() => _ExplorerState();
}

class ExplorerElement {
  final String path;

  final int size, type;
  final DateTime modified;
  ExplorerElement({
    required this.path,
    required this.type,
    required this.size,
    required this.modified,
  });
}

class _ExplorerState extends State<Explorer> {
  late Future<List<ExplorerElement>> _future;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('File Explorer - /')),
      body: FutureBuilder(
        future: _future,
        builder:
            (context, s) =>
                s.hasError
                    ? Text(s.error.toString())
                    : !s.hasData
                    ? CircularProgressIndicator()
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

  void _init([String path = '/']) {
    setState(() {
      // _future = ExplorerElement.readLocation(path);
    });
  }
}
