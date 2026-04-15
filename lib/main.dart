import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'db_helper.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final DBHelper db = DBHelper();
  List<Map<String, dynamic>> students = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  // 🔹 Load Data from Database
  Future<void> loadData() async {
    final data = await db.getData();
    setState(() {
      students = data;
    });
  }

  // 🔹 Load JSON and Insert into DB
  Future<void> loadJsonData() async {
    String data = await rootBundle.loadString('assets/data.json');
    List jsonResult = json.decode(data);

    for (var item in jsonResult) {
      await db.insertData(item['name']);
    }

    loadData();
  }

  // 🔹 Insert
  void insertStudent() async {
    await db.insertData("New Student");
    loadData();
  }

  // 🔹 Update
  void updateStudent() async {
    if (students.isNotEmpty) {
      await db.updateData(students[0]['id'], "Updated Name");
      loadData();
    }
  }

  // 🔹 Delete
  void deleteStudent() async {
    if (students.isNotEmpty) {
      await db.deleteData(students[0]['id']);
      loadData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Flutter SQLite CRUD"), centerTitle: true),
      body: Column(
        children: [
          SizedBox(height: 10),

          // 🔹 Buttons
          Wrap(
            spacing: 10,
            children: [
              ElevatedButton(onPressed: insertStudent, child: Text("Insert")),
              ElevatedButton(onPressed: loadJsonData, child: Text("Load JSON")),
              ElevatedButton(onPressed: updateStudent, child: Text("Update")),
              ElevatedButton(onPressed: deleteStudent, child: Text("Delete")),
            ],
          ),

          SizedBox(height: 20),

          // 🔹 Data List
          Expanded(
            child: students.isEmpty
                ? Center(child: Text("No Data Found"))
                : ListView.builder(
                    itemCount: students.length,
                    itemBuilder: (context, index) {
                      return Card(
                        child: ListTile(
                          title: Text(students[index]['name']),
                          subtitle: Text("ID: ${students[index]['id']}"),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
