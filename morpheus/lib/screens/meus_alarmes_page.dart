import 'package:flutter/material.dart';

class MeusAlarmesPage extends StatelessWidget {
  final List<Map<String, dynamic>> alarmesMock = [
    {"hora": "08:40 AM", "desc": "Todos os dias", "ativo": true},
    {"hora": "05:20 AM", "desc": "Somente às quartas-feiras", "ativo": true},
    {"hora": "10:00 AM", "desc": "Desativado", "ativo": false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0D0A2C),
      appBar: AppBar(
        title: Text("Meus Alarmes"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Alarmes Salvos",
                style: TextStyle(fontSize: 22, color: Colors.white)),
            SizedBox(height: 20),
            ...alarmesMock.map((a) {
              return Container(
                margin: EdgeInsets.only(bottom: 15),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(a["hora"],
                            style: TextStyle(
                                fontSize: 28,
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                        Text(a["desc"], style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                    Icon(
                      a["ativo"] ? Icons.check_circle : Icons.radio_button_unchecked,
                      color: Colors.amberAccent,
                    )
                  ],
                ),
              );
            }),
            Spacer(),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.all(20),
                backgroundColor: Colors.amber,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
              ),
              child: Center(
                child: Text("ADICIONAR ALARME",
                    style: TextStyle(fontSize: 20, color: Colors.black)),
              ),
            )
          ],
        ),
      ),
    );
  }
}
