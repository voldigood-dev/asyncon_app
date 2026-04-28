import 'package:flutter/material.dart';

class EventPage extends StatefulWidget {
  const EventPage({super.key});

  @override
  State<EventPage> createState() => _EventpageState();
}
final events =[
  {
    "speaker":"Dilane",
    "date":"18h30-20h30",
    "subject":"informatique",
    "avatar":"dilane",
  },
  {
    "speaker":"Alex",
    "date":"20h30-22h30",
    "subject":"chimie",
    "avatar":"alex",
  },
  {
    "speaker":"Megane",
    "date":"22h30-23h30",
    "subject":"genie civil",
    "avatar":"megane",
  }
];

class _EventpageState extends State<EventPage> {
  @override
  Widget build(BuildContext context) {
    return  Center(
      child: ListView.builder(
        itemCount:events.length,
        itemBuilder: (context, index){
          final event = events[index];
          final avatar = event['avatar'];
          final speaker= event['speaker'];
          final date = event['date'];
          final subject= event['subject'];
          return  Card(
              child:ListTile(
                leading: Image.asset("assets/images/$avatar.jpg"),
                title: Text("$speaker ($date)"),
                subtitle: Text("$subject"),
                trailing: Icon(Icons.info),
              )
          );
        },


      ),
    );

  }

}

