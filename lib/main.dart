import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yemek Tarifi App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      home: const MyHomePage(title: 'Yemek Tarifi App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {

    var ekranBilgisi = MediaQuery.of(context);
    final double ekranYuksekligi = ekranBilgisi.size.height;
    final double ekranGenisligi = ekranBilgisi.size.width;

    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.orange,
          title: Text(widget.title),
      ),
      body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                  width: ekranGenisligi,
                  child: Image.asset("images/yemekresim.jpeg")
              ),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: ekranGenisligi/8,
                      child: TextButton(
                        child: Yazi("BEĞEN", ekranGenisligi/25),
                        onPressed: (){
                          print("Beğenildi");
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: SizedBox(
                      height: ekranGenisligi/8,
                      child: TextButton(
                        child: Yazi("YORUM YAP", ekranGenisligi/25),
                        onPressed: (){
                          print("Yorum yapıldı");
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.deepOrange,
                          foregroundColor: Colors.white,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.all(ekranYuksekligi/100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Köfte",
                      style: TextStyle(
                        color: Colors.deepOrange,
                        fontWeight: FontWeight.bold,
                        fontSize: ekranGenisligi/20,
                      ),
                    ),
                    Row(
                      children: [
                        Yazi("Izgara Üzerinde Pişirime Uygun", ekranGenisligi/25),
                        Spacer(),
                        Yazi("8 Agustos", ekranGenisligi/25),
                      ],
                    ),
                  ],
                ),
              ),
              Yazi("Köfte harcını hazırlamak için, soğanları rendeleyin ve maydonozları ince ince kıyın, İsterseniz bir diş sarımsak da ekleyebilirsiniz. Soğan, maydonoz, kıyma, yumurta, zeytinyağı ve tuzu bir kaba alıp iyice yoğurun. Bu sırada istediğiniz baharatlarıda ekleyerek yoğurmaya devam edin. Hazırladığınız harcın üzerine streç filmle kaplayarak yarım saat buzdolabında dinlendirin. Ardından harçtan ceviz büyüklüğünde parçalar koparıp yuvarlayın. 1 cm olacak şekilde üzerine bastırarak yassılaştırın ve hafif yağda ızgarada kızartın. Afiyet olsun.",
                  ekranGenisligi/25),
            ],
          )
      ),

    );
  }
}

class Yazi extends StatelessWidget {
  String icerik;
  double yaziBoyut;

  Yazi(this.icerik, this.yaziBoyut);

  @override
  Widget build(BuildContext context) {
    return Text(icerik, style: TextStyle(fontSize: yaziBoyut),);
  }
}

