import 'package:flutter/material.dart';

class Magazalar extends StatefulWidget {
  const Magazalar({super.key});

  @override
  State<Magazalar> createState() => _MagazalarState();
}

class _MagazalarState extends State<Magazalar> {
  String secilenSehir = 'ADANA';
  
  // Şehir listesi
  final List<String> sehirler = [
    'ADANA',
    'AFYONKARAHISAR',
    'AKSARAY',
    'AMASYA',
    'ANKARA',
    'ANTALYA',
    'BURSA',
    'İSTANBUL',
    'İZMİR'
  ];

  // Mağaza verileri
  final Map<String, List<Map<String, dynamic>>> magazaVerileri = {
    'ADANA': [
      {
        'ad': 'Koçtaş Adana - M1 AVM',
        'adres': 'M1 Merkez Adana AVM Yeni mahalle Öğretmenler Bulvarı 15-84 A Blok no:1 Seyhan - Adana',
        'mesafe': '0 km'
      },
      {
        'ad': 'Koçtaş Adana Kozan ',
        'adres': 'Turgut Özal Bulvarı 150A Kozan/Adana',
        'mesafe': '0 km'
      },
      {
        'ad': 'Koçtaş Adana Yüreğir ',
        'adres': 'Serinevler Mahallesi, Mustafa Kemal Paşa Bulvarı NO: 109/2 Yüreğir / Adana',
        'mesafe': '0 km'
      },
      {
        'ad': 'Koçtaş Adana Seyhan Tellidere ',
        'adres': 'Tellidere mahallesi Mücahitler Caddesi No: 288 / A Seyhan / Adana',
        'mesafe': '0 km'
      }
    ],
  'İSTANBUL': [
  {
    'ad': 'Koçtaş İstanbul Avcılar',
    'adres': 'Avcılar Mahallesi, Atatürk Caddesi No: 123 Avcılar / İstanbul',
    'mesafe': '1.2 km'
  },
  {
    'ad': 'Koçtaş İstanbul Kadıköy',
    'adres': 'Kadıköy Mahallesi, Bağdat Caddesi No: 456 Kadıköy / İstanbul',
    'mesafe': '3.4 km'
  },
  {
    'ad': 'Koçtaş İstanbul Beylikdüzü',
    'adres': 'Beylikdüzü Mahallesi, E-5 Karayolu No: 789 Beylikdüzü / İstanbul',
    'mesafe': '7.1 km'
  },
  {
    'ad': 'Koçtaş İstanbul Şişli',
    'adres': 'Şişli Mahallesi, Büyükdere Caddesi No: 321 Şişli / İstanbul',
    'mesafe': '2.9 km'
  },
  {
    'ad': 'Koçtaş İstanbul Ümraniye',
    'adres': 'Tatlısu Mahallesi, Dudullu Yolu Caddesi No: 23 Ümraniye / İstanbul',
    'mesafe': '5.6 km'
  },
  {
    'ad': 'Koçtaş İstanbul Kartal',
    'adres': 'Soğanlık Yeni Mahallesi, Ankara Caddesi No: 98 Kartal / İstanbul',
    'mesafe': '11.0 km'
  },
  {
    'ad': 'Koçtaş İstanbul Bakırköy',
    'adres': 'Zuhuratbaba Mahallesi, İncirli Caddesi No: 45 Bakırköy / İstanbul',
    'mesafe': '4.3 km'
  },
  {
    'ad': 'Koçtaş İstanbul Ataşehir',
    'adres': 'Barbaros Mahallesi, Halk Caddesi No: 66 Ataşehir / İstanbul',
    'mesafe': '6.8 km'
  },
  {
    'ad': 'Koçtaş İstanbul Maltepe',
    'adres': 'Feyzullah Mahallesi, Bağdat Caddesi No: 144 Maltepe / İstanbul',
    'mesafe': '9.5 km'
  },
  {
    'ad': 'Koçtaş İstanbul Bahçelievler',
    'adres': 'Şirinevler Mahallesi, Mahmutbey Caddesi No: 12 Bahçelievler / İstanbul',
    'mesafe': '3.9 km'
  },
],

  };

  List<Map<String, dynamic>> filtrelenmismagazalar() {
    if (secilenSehir == 'ADANA' || secilenSehir == 'İSTANBUL') {
      return magazaVerileri[secilenSehir] ?? [];
    } else {
 //diğer şehirler içinde istanbulu gösteriyorum
      return magazaVerileri['İSTANBUL'] ?? [];
    }
  }

  void _showCitySelectionSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(//bunu görmedik hiç ekranın alt kısmından açılan yapı için illeri gösteriyor
          initialChildSize: 0.5, // Başlangıçta ekranın %60'ını kaplar
          minChildSize: 0.3, // Minimum %30'unu kaplar
          maxChildSize: 0.5, // Maksimum %90'ını kaplar
          expand: false,
          builder: (_, scrollController) {
            return Column(
              children: [
                Container(
                  color: Color(0xFFEC6E00),
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context); 
                        },
                        child: Text(
                          'Vazgeç',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                      Text(
                        'Tamam',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    controller: scrollController,
                    itemCount: sehirler.length,
                    itemBuilder: (context, index) {
                      final sehir = sehirler[index];
                      return ListTile(
                        title: Text(
                          sehir,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: secilenSehir == sehir ? Color(0xFFEC6E00) : Colors.black,
                          ),
                        ),
                        onTap: () {
                          setState(() {
                            secilenSehir = sehir;
                          });
                          Navigator.pop(context); 
                        },
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 150,
        leading: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 2, 1),
          child: Text(
            "Mağazalar",
            style: TextStyle(
              fontSize: 17,
              color: Colors.white,
              fontWeight: FontWeight.w500
            ),
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 8),
            child: Icon(
              Icons.location_on,
              size: 26,
              color: Colors.white,
            ),
          )
        ],
        backgroundColor: Color(0xFFEC6E00),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Mağaza Bul başlığı
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Mağaza Bul',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          
          // İl seçimi
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'İl',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
              ),
            ),
          ),
          
          // Dropdown yerine tıklanabilir alan
          GestureDetector(
            onTap: () => _showCitySelectionSheet(context),
            child: Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    secilenSehir,
                    style: TextStyle(fontSize: 16),
                  ),
                  Icon(Icons.keyboard_arrow_down),
                ],
              ),
            ),
          ),
          
          // Mağaza sayısı
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Toplam ${filtrelenmismagazalar().length} mağaza',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ),
          
          SizedBox(height: 8),
          
          // Mağaza listesi
         Expanded(
  child: ListView.separated(
    itemCount: filtrelenmismagazalar().length,
    separatorBuilder: (context, index) => Divider(
      color: Colors.grey.shade300,
      thickness: 1,
      height: 0,
    ),
    itemBuilder: (context, index) {
      final magaza = filtrelenmismagazalar()[index];
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 17, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Başlık ve Mesafe
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    magaza['ad'],
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  magaza['mesafe'],
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
            SizedBox(height: 6),

            // Adres
            Text(
              magaza['adres'],
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 6),

            // Yol Tarifi
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Yol tarifi açılıyor...'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: Text(
                'Yol Tarifi',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade700,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      );
    },
  ),
),

        ],
      ),
    );
  }
}

