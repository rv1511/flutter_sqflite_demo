import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:sqflite_demo/screen/add.dart';
import 'package:sqflite_demo/services/db_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<Map<String,dynamic>> _recoreds=[];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadData();
  }

Future<void> _loadData()async{
  final data = await DatabaseHelper.instance.fetchAll();
  setState(() {
    _recoreds = data;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Center(
          child: Text(
            "Read Data",
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddScreen(),
            ),
          ).then((value) => _loadData());
        },
        tooltip: "Insert Data",
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
    
      body: _recoreds.isEmpty
      ? const Center(child: Text("No Data found"),)
      :ListView.builder(
        itemCount: _recoreds.length,

        itemBuilder: (Context,index){
        final item = _recoreds[index];
        return ListTile(
          title: Text(item[DatabaseHelper.firstName]),
          subtitle: Text(item[DatabaseHelper.userId].toString()),
        );
      })
    );
  }
}
