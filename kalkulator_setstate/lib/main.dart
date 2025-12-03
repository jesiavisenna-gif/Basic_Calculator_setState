import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: KalkulatorSederhana()));
}

class KalkulatorSederhana extends StatefulWidget {
  @override
  _KalkulatorSederhanaState createState() => _KalkulatorSederhanaState();
}

class _KalkulatorSederhanaState extends State<KalkulatorSederhana> {
  TextEditingController angka1Controller = TextEditingController();
  TextEditingController angka2Controller = TextEditingController();

  double hasil = 0;

  void hitung(String operasi) {
    double a = double.tryParse(angka1Controller.text) ?? 0;
    double b = double.tryParse(angka2Controller.text) ?? 0;

    setState(() {
      switch (operasi) {
        case '+':
          hasil = a + b;
          break;
        case '-':
          hasil = a - b;
          break;
        case '*':
          hasil = a * b;
          break;
        case '/':
          hasil = b != 0 ? a / b : double.nan;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Kalkulator setState")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: angka1Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Angka pertama"),
            ),
            TextField(
              controller: angka2Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Angka kedua"),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () => hitung('+'), child: Text("Tambah")),
                ElevatedButton(onPressed: () => hitung('-'), child: Text("Kurang")),
                ElevatedButton(onPressed: () => hitung('*'), child: Text("Kali")),
                ElevatedButton(onPressed: () => hitung('/'), child: Text("Bagi")),
              ],
            ),
            SizedBox(height: 30),
            Text(
              "Hasil: $hasil",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    );
  }
}
