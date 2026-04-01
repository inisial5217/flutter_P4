import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyApp(year: 2026, name: 'Teknik Informatika'),
  ));
}

class MyApp extends StatelessWidget {
  final int year;
  final String name;

  MyApp({required this.year, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Pertemuan 4 - $name $year',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: NumberScreen(),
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
    return ListView(
      padding: EdgeInsets.all(15),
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
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      margin: EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                widget.photo,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Rp. ${widget.hargaSatuan * qty}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.deepOrange,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.remove, color: Colors.indigo, size: 20),
                    onPressed: () {
                      setState(() {
                        if (qty > 0) {
                          qty--;
                        }
                      });
                    },
                  ),
                  Text(
                    qty.toString(),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.indigo,
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.add, color: Colors.indigo, size: 20),
                    onPressed: () {
                      setState(() {
                        qty++;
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