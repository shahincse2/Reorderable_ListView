import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Map<String, dynamic>> items = [
    {"id": 1, "title": "Title 1", "subTitle": 'SubTitle 1'},
    {"id": 2, "title": "Title 2", "subTitle": 'SubTitle 2'},
    {"id": 3, "title": "Title 3", "subTitle": 'SubTitle 3'},
    {"id": 4, "title": "Title 4", "subTitle": 'SubTitle 4'},

    {"id": 5, "title": "Title 5", "subTitle": 'SubTitle 5'},
    {"id": 6, "title": "Title 6", "subTitle": 'SubTitle 6'},
    {"id": 7, "title": "Title 7", "subTitle": 'SubTitle 7'},
    {"id": 8, "title": "Title 8", "subTitle": 'SubTitle 8'},
    {"id": 99, "title": "Title 44", "subTitle": 'Change it'},

    {"id": 9, "title": "Title 9", "subTitle": 'SubTitle 9'},
    {"id": 10, "title": "Title 10", "subTitle": 'SubTitle 10'},
    {"id": 11, "title": "Title 11", "subTitle": 'SubTitle 11'},
    {"id": 12, "title": "Title 12", "subTitle": 'SubTitle 12'},

    {"id": 13, "title": "Title 13", "subTitle": 'SubTitle 13'},
    {"id": 14, "title": "Title 14", "subTitle": 'SubTitle 14'},
    {"id": 15, "title": "Title 15", "subTitle": 'SubTitle 15'},
    {"id": 16, "title": "Title 16", "subTitle": 'SubTitle 16'},

    {"id": 17, "title": "Title 17", "subTitle": 'SubTitle 17'},
    {"id": 18, "title": "Title 18", "subTitle": 'SubTitle 18'},
    {"id": 19, "title": "Title 19", "subTitle": 'SubTitle 19'},
    {"id": 20, "title": "Title 20", "subTitle": 'SubTitle 20'},
  ];

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex--;

      final item = items.removeAt(oldIndex);
      items.insert(newIndex, item);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff918DE7),
      appBar: AppBar(
        title: const Text(
          "Reorderable List View",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Color(
          0xff7472B7,
        ).withValues(alpha: 0.3, green: 0.15, red: 0.01),
      ),
      body: ReorderableListView.builder(
        itemCount: items.length,
        onReorder: _onReorder,
        padding: const EdgeInsets.all(10),
        itemBuilder: (context, index) {
          final item = items[index];

          return Card(
            color: Color(
              0xff7472B7,
            ).withValues(alpha: 0.3, green: 0.15, red: 0.01),
            key: ValueKey(item['id']),
            elevation: 2,
            shadowColor: Colors.white70,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: const Icon(Icons.drag_handle, color: Colors.white),
              title: Text(
                item['title'],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                item['subTitle'],
                style: TextStyle(color: Colors.white),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.white,
              ),
            ),
          );
        },
      ),
    );
  }
}
