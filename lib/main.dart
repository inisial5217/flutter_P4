import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: MyApp(year: 2026, name: 'Teknik Informatika')));
}

class MyApp extends StatelessWidget {
  final int year;
  final String name;

  MyApp({required this.year, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text('Pertemuan 4 - $name $year '),
      ),
      body: Container(margin: EdgeInsets.all(10), child: NumberScreen()),
    );
  }
}

class NumberScreen extends StatefulWidget {
  @override
  NumberScreenState createState() => NumberScreenState();
}

class NumberScreenState extends State<NumberScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          ProdukCard(
            name: 'Gelas Putih',
            photo: 'https://picsum.photos/id/30/367/267',
            hargaSatuan: 15000,
          ),
          ProdukCard(
            name: 'Kopi Hitam',
            photo: 'https://picsum.photos/id/43/367/267',
            hargaSatuan: 12000,
          ),
          ProdukCard(
            name: 'Kamera Retro',
            photo: 'https://picsum.photos/id/250/367/267',
            hargaSatuan: 750000,
          ),
        ],
      ),
    );
  }
}

class ProdukCard extends StatefulWidget {
  final String name;
  final String photo;
  final int hargaSatuan;

  ProdukCard({required this.name, required this.photo, required this.hargaSatuan});

  @override
  _ProdukCardState createState() => _ProdukCardState();
}

class _ProdukCardState extends State<ProdukCard> {
  int qty = 0;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Row(
          children: [
            Expanded(
              flex: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Image.network(
                    widget.photo,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Rp. ${widget.hargaSatuan * qty}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.add),
                    onPressed: () {
                      setState(() {
                        qty++;
                      });
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 5,
              child: Row(
                children: [
                  Text(qty.toString()),
                  IconButton(
                    icon: Icon(Icons.remove),
                    onPressed: () {
                      setState(() {
                        if (qty > 0) {
                          qty--;
                        }
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}