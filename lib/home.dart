import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Students> _list = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('students').snapshots(),
        
        builder: (context, snapshot) {
          _list.clear();
          if(snapshot.connectionState==ConnectionState.waiting){
            return  Center(
              child: CircularProgressIndicator(),
            );
          }
          for(QueryDocumentSnapshot<Map<String, dynamic>> doc in snapshot.data!.docs){
            _list.add(Students(id: doc.id, name: doc.get('name'), roll: doc.get('roll'), course: doc.get('course')));
          }
          return ListView.builder(
              itemCount:_list.length ,
              itemBuilder: (context, index) {
            final studentsDetail=_list[index];
            return ListTile(
                title: Text('Name: ${studentsDetail.name}'),
              subtitle: Text('Course: ${studentsDetail.course}, Roll: ${studentsDetail.roll}'),

            );
          });
        },
      ),
    );
  }
}

class Students {
  String id;
  String name;
  int roll;
  String course;

  Students({required this.id,required this.name, required this.roll, required this.course});
}
