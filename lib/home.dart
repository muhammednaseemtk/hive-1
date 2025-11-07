import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _controller = TextEditingController();
  final box = Hive.box('data');

  void addData(String name) async {
    await box.add(name);
    _controller.clear();
  }

  void deleteData(int index) async {
    await box.deleteAt(index);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,
        centerTitle: true,
        title: Text('Home'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (_controller.text.isNotEmpty) {
                addData(_controller.text);
                setState(() {});
              }
            },
            child: Text('Okay', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          SizedBox(height: 10),
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: box.listenable(),
              builder: (context, Box box, _) {
                if (box.isEmpty) {
                  return Center(child: Text('No Data Found'));
                } else {
                  final reversedKey = box.keys.toList().reversed.toList();
                  return ListView.builder(
                    
                    itemCount: box.length,
                    itemBuilder: (context, index) {
                      final key = reversedKey[index];
                      final data = box.get(key);
                      return Card(
                        child: ListTile(
                          title: Text(data.toString()),
                          trailing: IconButton(
                            onPressed: () {
                              deleteData(box.length - 1 - index);
                              setState(() {});
                            },
                            icon: Icon(Icons.delete),
                          ),
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
