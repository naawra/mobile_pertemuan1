import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ini buat matiin banner dibugging yang muncul di pojok kanan atas
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),

      home: Scaffold(
        appBar: AppBar(
          // bisa styling di AppBar pakai foregroundColor atau di TextStyle pakai color
          // kalau di AppBar pakai foregroundColor, maka semua widget di AppBar akan berubah warna
          title: Text('Pertemuan 1', style: TextStyle(color: Colors.blueAccent)),
          actions: [
            Icon(Icons.home),
            Icon(Icons.phone)
            ],
          backgroundColor: Colors.amber,
          foregroundColor: Colors.white,
        ),

        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
          
              children: [
                Image.network(
                  'https://cdn.omlet.com/images/originals/breed_abyssinian_cat.jpg',
                  width: 200,
                  height: 200
                  ),
                Image.asset('assets/foto1.png'),
                Text('WoiTulung!', 
                  style: 
                  TextStyle(
                      fontSize: 24, 
                      fontWeight: FontWeight.bold),
                      ), 
                Row(
                  children: [
                    Text('aplikasi woiTulung ini'),
                    Spacer(),
                    Text('belu, ada apk nya tapi'),
                  ],
                ),
                SizedBox(height: 10,),
                TextField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Masukkan Nama',
                    hintText: 'Nama Kamu Siapa?'
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: double.infinity,
                    height: 100,
                    color: Colors.blueAccent,
                    child: ElevatedButton(
                      onPressed: (){}, 
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        ),
                      child: Text('Tolong Aku!', style: TextStyle(color: Colors.white)),
                      ),
                  ),
                ),
                
                  
                ]
            ),
          ),
        ),
      ),
    );
  }
}
