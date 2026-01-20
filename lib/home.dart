import 'dart:async';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _timer;

  final List<String> _images = [
    'assets/images/1.jpeg',
    'assets/images/2.jpeg',
    'assets/images/3.jpeg',
  ];

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
  }

  void _startAutoSlide() {
    _timer = Timer.periodic(Duration(seconds: 3), (timer) {
      if (_currentPage < _images.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      _pageController.animateToPage(
        _currentPage,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Stack(
        children: [
          // Baris pertama: Slide image auto per 3 detik
          SizedBox(
            height: 200,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
                color: Colors.grey,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _images.length,
                  itemBuilder: (context, index) {
                    return Image.network(
                      _images[index],
                      fit: BoxFit.cover,
                    );
                  },
                ),
              ),
            ),
          ),
           Positioned(
            top: 20,
            right: 20,
            
              child: Container(
                width: 25,
                height: 25,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  shape: BoxShape.circle,
                ),
               
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: Icon(Icons.notifications, color: Colors.white, size: 20),
                    onPressed: () {
                      // Action for notification: Menampilkan popup dengan daftar notifikasi
                      showDialog(
                        context: context,  // Pastikan context tersedia (dari widget induk)
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text('Notifikasi'),
                            content: SizedBox(
                              width: double.maxFinite,
                              child: ListView(
                                shrinkWrap: true,
                                children: [
                                  // Contoh daftar notifikasi (ganti dengan data dinamis jika ada)
                                  ListTile(
                                    leading: Icon(Icons.info),
                                    title: Text('Notifikasi 1'),
                                    subtitle: Text('Ini adalah notifikasi pertama.'),
                                  ),
                                  ListTile(
                                    leading: Icon(Icons.warning),
                                    title: Text('Notifikasi 2'),
                                    subtitle: Text('Ini adalah notifikasi kedua.'),
                                  ),
                                  ListTile(
                                    leading: Icon(Icons.check_circle),
                                    title: Text('Notifikasi 3'),
                                    subtitle: Text('Ini adalah notifikasi ketiga.'),
                                  ),
                                  // Tambahkan lebih banyak jika diperlukan
                                ],
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();  // Menutup dialog
                                },
                                child: Text('Tutup'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ),
            
          ),
          // Baris kedua: Container di atas layer slide, warna putih, sudut atas rounded, efek shadow
          Positioned(
            top: 150,
            left: 20,
            right: 20,
            child: Container(
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Column(
                    children: [
                      Text(
                        'Hello, Sri Rahayu!',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                      
                      SizedBox(
                  
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            spacing: 4.0,
                            children: [
                             Expanded(
                               child: Container(
                                height: 50.0,
                                width: 50.0,
                                decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 255, 253, 198),
                                  border: Border.all(color: Colors.grey, width: 1.0),
                                  borderRadius: BorderRadius.all(Radius.circular(16.0)),
                                  
                                ),                 
                                 child: Padding(
                                   padding: const EdgeInsets.all(8.0),
                                   child: Column(
                                     children: [
                                       Text(
                                        '12 days',
                                        style: TextStyle(color: const Color.fromARGB(255, 39, 75, 40),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14.0),
                                        ),
                                        Text(
                                          'remain of annual leave',
                                          style: TextStyle(color: Colors.green,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 8.0),
                                        ),
                                     ],
                                   ),
                                 ),   
                                ),
                               
                             ),
                              Expanded(
                                child: Container(
                                  height: 50.0,
                                  width: 50.0,
                                  decoration: BoxDecoration(
                                  color: Colors.blue,
                                  border: Border.all(color: Colors.grey, width: 1.0),
                                  borderRadius: BorderRadius.all(Radius.circular(16.0)),
                                  
                                ),                 
                                 child: Padding(
                                   padding: const EdgeInsets.all(8.0),
                                   child: Column(
                                     children: [
                                      Icon(
                                        Icons.beach_access,
                                        color: const Color.fromARGB(255, 39, 75, 40),
                                        size: 20.0,
                                      ),
                                       Text(
                                        'Take Leave',
                                        style: TextStyle(color: const Color.fromARGB(255, 39, 75, 40),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14.0),
                                        ),
                                        
                                     ],
                                   ),
                                 ),   
                                  
                                ),
                              ),
                              
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ),
            ),
          ),
          // Baris ketiga dan keempat: Container untuk button dan cards
          Padding(
            padding: const EdgeInsets.only(top: 280),
            child: Column(
              children: [
                // Baris ketiga: Container dengan 2 container untuk button check in dan check out
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(right: 10),
                          child: ElevatedButton(
                            onPressed: () {
                              // Action for Check In
                            },
                            child: Text('Check In'),
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 15),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(left: 10),
                          child: ElevatedButton(
                            onPressed: () {
                              // Action for Check Out
                            },
                            child: Text('Check Out'),
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 15),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                // Baris keempat: 4 card
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildCard('Card 1'),
                      _buildCard('Card 2'),
                      _buildCard('Card 3'),
                      _buildCard('Card 4'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(String title) {
    return Expanded(
      child: Card(
        elevation: 5,
        child: Container(
          height: 100,
          child: Center(
            child: Text(
              title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}