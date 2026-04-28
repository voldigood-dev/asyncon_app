import 'package:flutter/material.dart';

import 'EventPage.dart';



class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/anos_voldigoad.jpg",
              width: 100,
              height: 100,
              fit: BoxFit.cover,

            ),
            const Text("asynconf 2026",
              style: TextStyle(
                fontSize: 46,
              ),

            ),
            const Text("salon virtuel de l'informatique du 1 au 30 avril 2026",
              style: TextStyle(
                  fontSize: 24
              ),
              textAlign: TextAlign.center ,
            ),
            Padding(padding: EdgeInsets.only(top: 50)),
            ElevatedButton.icon(
              style: ButtonStyle(
                  padding: MaterialStatePropertyAll(EdgeInsets.all(20)),
                  backgroundColor: MaterialStatePropertyAll(Colors.green)
              ),
              onPressed: () {
                Navigator.push(
                    context,
                    PageRouteBuilder(
                        pageBuilder: (_, __, ___)=> EventPage()
                    )
                );
              },
              label: Text("afficher le planning",
                style: TextStyle(
                    fontSize: 20
                ),
              ),
              icon:Icon(Icons.calendar_month),
            )
          ],
        )
    );

  }
}


