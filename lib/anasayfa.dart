import 'package:flutter/material.dart';
import 'package:koctas_clone/hesabim_sayfasi.dart';
import 'package:koctas_clone/kategori_sayfasi.dart';
import 'package:koctas_clone/magazalar.dart';
import 'package:koctas_clone/sepetim.dart';

class Anasayfa extends StatefulWidget {
  const Anasayfa({super.key});

  @override
  State<Anasayfa> createState() => _AnasayfaState();
}

class _AnasayfaState extends State<Anasayfa> {
  
  int _currentIndex = 0;

  final List<Widget> _pages = [
    AnaSayfaIcerik(),  
    KategoriSayfasi(),
    SepetimSayfasi(),
    HesabimSayfasi(),
    Magazalar(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
}
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      // SADECE index 0 ve 1 için AppBar
      appBar: (_currentIndex == 0 || _currentIndex == 1)
          ? AppBar(
        backgroundColor: Color(0xFFEC6E00),
        leading:  IconButton(onPressed: (){}, icon: Icon(Icons.more_vert,color: Colors.white,)),
        title: Expanded(
          child: Container(
            color: Colors.white, 
            child: TextField(decoration: InputDecoration(
              icon: Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Icon(Icons.search,color: Colors.grey.shade400,),
              ),
              hintText: "Ürün, kategori veya marka ara",
              hintStyle: TextStyle(fontSize: 13),
              
              border: InputBorder.none,
              
            ),),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Icon(Icons.qr_code_scanner,color: Colors.white,),
          ),],
      )
          : null,
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}

    
  

class AnaSayfaIcerik extends StatelessWidget {
  const AnaSayfaIcerik({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return  SingleChildScrollView(
      child: Column(
        children: [
           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Container(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    //story çağırıp tanımladığımız değerleri verdik.
                   children:  [
                   StoryKismi(imageUrl: "https://koctas-img.mncdn.com/static/2022/anaslider/7_7_25_haftanin_firsatlari_v2_1750x900.jpg", label: "Yepyeni Fırsatlar gel.."),
                    StoryKismi(imageUrl: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002515552/5002515552_1_MC/9410657681458_1751270435777.jpg", label: "Kampa Hazırlan.."),
                    StoryKismi(imageUrl: "https://koctas-img.mncdn.com/mnpadding/300/300/ffffff/productimages/2000035028/2000035028_7_MC/9409625391154_1751358578428.jpg", label: "Koçtaş Soğutucuları"),
                    StoryKismi(imageUrl: "https://koctas-img.mncdn.com/mnpadding/300/300/ffffff/productimages/5000527532/5000527532_1_MC/9001620602930_1703142045652.png", label: "Bahçe Koçtaş'la güzel"),
                    StoryKismi(imageUrl: "https://koctas-img.mncdn.com/mnpadding/300/300/ffffff/productimages/5000161973/5000161973_1_MC/8900384194610_1690228859187.jpg", label: "Deniz,kum, güneş!..."),
                    StoryKismi(imageUrl: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5000894780/5000894780_1_MC/9094285033522_1716426025474.jpg", label: "Serinleten Fırsat!"),
                    StoryKismi(imageUrl: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/1000402145/1000402145_1_MC/8823816290354_1714734105807.jpg", label: "Yepyeni bir banyo"),
                    StoryKismi(imageUrl: "https://koctas-img.mncdn.com/mnresize/600/600/productimages/1000670801/1000670801_1_MC/8849211916338_1671718735948.jpg", label: "Çocuklara iyi tatiller!"),
                    StoryKismi(imageUrl: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5000345411/5000345411_1_MC/8951872520242_1697537180672.png", label: "Arabasını sevenler.."),
                    StoryKismi(imageUrl: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5000820761/5000820761_1_MC/9078935060530_1734437092457.jpg", label: "Sporculara özel"),
             
                      // ...
                    ],
                  ),
                )
             ,
              ),
           ),
           SizedBox(height: 10,),
           KategoriSlider(),
    
           SizedBox(height: 20,),
           EnCokSatanlar(),
           SizedBox(height: 20,),
    
          
           Container(
            height: 220,
            width: 410,
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage("resimler/ilhambul.jpg",),fit: BoxFit.cover)
            ),
           ),
    
           SizedBox(height: 10,),
    
           Container(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Text(
              
                "Sepete Eklediklerin ve İncelediklerin🔎😍",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
            ),
           ),
                     SizedBox(height: 10,),

           UrunKaydirma(veri: urunler),
    
           SizedBox(height: 20,),
    
           Container(
            height: 230,
            width: 410,
            decoration: BoxDecoration(
              image: DecorationImage(image: NetworkImage("https://koctas-img.mncdn.com/static/2022/anaslider/7_7_25_ankastre_firsatlari_1750x900.jpg"),fit: BoxFit.cover)
            ),
           ),
    
           
    
         Container(
      padding: const EdgeInsets.only(left: 12, top: 15, bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Yazılar sola hizalı
        children: [
    Text(
      'Her Eve Lazım Seçenekler!',
      style: TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 19,
      ),
    ),
    SizedBox(height: 8),
    Row(
      
      children: [
        Text(
          'Alışverişe Başla',
          style: TextStyle(
            fontSize: 15,
            color: Colors.black,
          ),
        ),
        SizedBox(width: 6),
        CircleAvatar(
          radius: 14,
          backgroundColor: Colors.grey.shade700,
          child: Icon(
            Icons.arrow_forward_sharp,
            size: 16,
            color: Colors.white,
          ),
        ),
      ],
    ),
        ],
      ),
    ),
    
    SizedBox(height: 10),
    
    //Alttaki 4lü containerlar başlangıç 
     Container(
            height: 230,
            width: 410,
            decoration: BoxDecoration(
              image: DecorationImage(image: NetworkImage("https://koctas-img.mncdn.com/static/2022/anaslider/17_6_25_ceyiz_paketleri_1750x900.jpg",),fit: BoxFit.cover)
            ),
           ),
    
           
    
         Container(
      padding: const EdgeInsets.only(left: 12, top: 15, bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Yazılar sola hizalı
        children: [
    Text(
      'Evlilik Hazırlıklarında Koçtaş Yanında!',
      style: TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 19,
      ),
    ),
    SizedBox(height: 8),
    Row(
      
      children: [
        Text(
          'Alışverişe Başla',
          style: TextStyle(
            fontSize: 15,
            color: Colors.black,
          ),
        ),
        SizedBox(width: 6),
        CircleAvatar(
          radius: 14,
          backgroundColor: Colors.grey.shade700,
          child: Icon(
            Icons.arrow_forward_sharp,
            size: 16,
            color: Colors.white,
          ),
        ),
      ],
    ),
        ],
      ),
    ),
    
    SizedBox(height: 10,),
    
     Container(
            height: 230,
            width: 410,
            decoration: BoxDecoration(
              image: DecorationImage(image: NetworkImage("https://koctas-img.mncdn.com/static/2022/anaslider/1_7_26_batarya_1750x900.jpg",),fit: BoxFit.cover)
            ),
           ),
    
           
    
         Container(
      padding: const EdgeInsets.only(left: 12, top: 15, bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Yazılar sola hizalı
        children: [
    Text(
      'Eca Bataryada Yaz Fırsatları!',
      style: TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 19,
      ),
    ),
    SizedBox(height: 8),
    Row(
      
      children: [
        Text(
          'Alışverişe Başla',
          style: TextStyle(
            fontSize: 15,
            color: Colors.black,
          ),
        ),
        SizedBox(width: 6),
        CircleAvatar(
          radius: 14,
          backgroundColor: Colors.grey.shade700,
          child: Icon(
            Icons.arrow_forward_sharp,
            size: 16,
            color: Colors.white,
          ),
        ),
      ],
    ),
        ],
      ),
    ),
    
    SizedBox(height: 10,),
    
     Container(
            height: 230,
            width: 410,
            decoration: BoxDecoration(
              image: DecorationImage(image: NetworkImage("https://koctas-img.mncdn.com/static/2022/anaslider/3_6_25_gida_sogutma_1750x900.jpg",),fit: BoxFit.cover)
            ),
           ),
    
           
    
         Container(
      padding: const EdgeInsets.only(left: 12, top: 15, bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Yazılar sola hizalı
        children: [
    Text(
      'Yazlıkta ve Kampta Oto Buzlukları!',
      style: TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 19,
      ),
    ),
    SizedBox(height: 8),
    Row(
      
      children: [
        Text(
          'Alışverişe Başla',
          style: TextStyle(
            fontSize: 15,
            color: Colors.black,
          ),
        ),
        SizedBox(width: 6),
        CircleAvatar(
          radius: 14,
          backgroundColor: Colors.grey.shade700,
          child: Icon(
            Icons.arrow_forward_sharp,
            size: 16,
            color: Colors.white,
          ),
        ),
      ],
    ),
        ],
      ),
    ),
    
    //Alttaki 4lü containerlar bitiş
        ],
        
      ),
      
    );
  }
}
//Story kısmı widgetı
class StoryKismi extends StatelessWidget {
  final String imageUrl;
  final String label;

   StoryKismi({
    required this.imageUrl,
    required this.label,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Container(
  padding: const EdgeInsets.all(2), // border kalınlığı
  decoration: BoxDecoration(
    gradient: const LinearGradient(
      colors: [Colors.orange, Colors.purple], // geçişli renkler
    ),
    shape: BoxShape.circle, 
  ),
  child: Container(
    width: 60,
    height: 60,
    decoration:  BoxDecoration(
      color: Colors.white, // içerik arka planı
      shape: BoxShape.circle,
      image: DecorationImage(
        image: NetworkImage(imageUrl),
        fit: BoxFit.cover,
      ),
    ),
  ),
)
,
           SizedBox(height: 10),
          SizedBox(
            width: 70,
            child: Text(
              label,
              style:  TextStyle(fontSize: 12),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
//Story kısmı bitiş

//Kategori kısmı ve altındaki resimler başlangıçç
class KategoriSlider extends StatefulWidget {
  const KategoriSlider({super.key});

  @override
  State<KategoriSlider> createState() => _KategoriSliderState();
}

class _KategoriSliderState extends State<KategoriSlider> {
  int selectedIndex = 0;

  final List<String> kategoriBasliklari = [
    "Kampanyalar",
    "❄ Serinleten İndirimler ❄",
    "İlham & Öneriler 💫",
  ];

  final List<String> kategoriGorselleri = [
    "https://koctas-img.mncdn.com/static/2022/anaslider/7_7_25_haftanin_firsatlari_v2_1750x900.jpg",
    "https://koctas-img.mncdn.com/static/2022/anaslider/13_6_25_sogutucular_1750x900.jpg",
    "https://koctas-img.mncdn.com/static/2022/anaslider/17_6_25_ceyiz_paketleri_1750x900.jpg",
  ];

 final List<String> kategoriBaslikSatiri = [
  "Yaza İlham Veren",
  "ECA Inverter Klima'da",
  "Düğün Alışverişinde de",
];

final List<String> kategoriAltSatiri = [
  "İndirimler Başladı!",
  "Montaj Dahil Fırsatı!",
  "Koçtaş Yanında",
];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Başlıklar
        Padding(
          padding:  EdgeInsets.symmetric(vertical: 10),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(kategoriBasliklari.length, (index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Container(
                    padding:
                         EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    margin:  EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      color: selectedIndex == index
                          ? Colors.orange.shade100
                          : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      kategoriBasliklari[index],
                      style: TextStyle(
                        color: selectedIndex == index
                            ? Color(0xFFEC6E00)
                            : Colors.black,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),

        // Fotoğraf ve açıklama
        Padding(
  padding: const EdgeInsets.symmetric(horizontal: 12),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        height: 180,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: NetworkImage(kategoriGorselleri[selectedIndex]),
            fit: BoxFit.contain,
          ),
        ),
      ),
      
       SizedBox(height: 12),
      Padding(
        padding: 
         EdgeInsets.only(left: 8),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  kategoriBaslikSatiri[selectedIndex],
                  style: 
                   TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                Text(
                  kategoriAltSatiri[selectedIndex],
                  style: 
                   TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Spacer(),
            Padding(
  padding: EdgeInsets.only(left:8,right: 8),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      Container(
  height: 40,
  width: 80,
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(50),
    color: Color(0xFFEC6E00),
  ),
  alignment: Alignment.center,
  child: Row(
    mainAxisAlignment: MainAxisAlignment.center, // Ortalar
    children: [
      Text(
        selectedIndex == 0
            ? '1/3'
            : selectedIndex == 1
                ? '2/3'
                : selectedIndex == 2
                    ? '3/3'
                    : '',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      SizedBox(width: 5), // Metin ile icon arası boşluk
      Icon(
        Icons.arrow_forward, // Sağ ok ikonu
        color: Colors.white,
        size: 18,
      ),
    ],
  ),
),

    ],
  ),
),

          ],
        ),
      ),
      

  
      
       
      
    ],
  ),
),

      ],
    );
  }
}

//Kategori kısmı ve altındaki resimler bitiş


//En Çok Satanlar Kısmı başlangıç
class EnCokSatanlar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Arka plan resmi
       Container(
  height: 180,
  width: double.infinity,
  color: Color(0xFFEC6E00), // Burada istediğin rengi verebilirsin
),


        // İçerik
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
               SizedBox(height: 16),
               Row(
                 children: [
                   Text(
                    "Koçtaş'ın En Çok Satan Ürünleri!",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                                 ),
                 ],
               ),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1,
                children: [
                  kategoriKarti("Mutfak", "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5001103588/5001103588_1_MC/9142822043698_1728648172541.jpg"),
                  kategoriKarti("Banyo", "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/1000402145/1000402145_1_MC/8823816290354_1714734105807.jpg"),
                  kategoriKarti("Mobilya", "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002201235/5002201235_1_MC/9366022422578_1741269684497.jpg"),
                  kategoriKarti("Bahçe", "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5000410330/5000410330_1_MC/8973368819762_1699632066793.jpg"),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget kategoriKarti(String baslik, String resimUrl) {
    return Card(
       shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.zero, // Tüm köşeleri sıfır yapar
    ),
      elevation: 1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Image.network(
              resimUrl,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  baslik,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                 Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                                      color: Colors.grey.shade800,
                  borderRadius: BorderRadius.circular(20),

                  ),
                  child: Icon(Icons.arrow_forward,size: 18,color: Colors.white,)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
//En Çok Satanlar Kısmı bitiş

//sepete eklediklerin ve incelediklerin kısmı listviewbuilder kullandık

class Urun {
  final String gorsel;
  final String isim;
  final String fiyat;

  const Urun({
    required this.gorsel,
    required this.isim,
    required this.fiyat,
  });
}

const List<Urun> urunler = [
  Urun(
    gorsel:
        'https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5001350922/5001350922_1_MC/9207665131570_1728547270560.jpg',
    isim: 'Teka Stone 60 B Tg Metalik Siyah Evye',
    fiyat: '10.558,00 TL',
  ),
  Urun(
    gorsel:
        'https://koctas-img.mncdn.com/mnresize/600/600/productimages/2000027544/2000027544_1_MC/8800583876658_1640327403138.jpg',
    isim: 'Opp Masa Üstü Vantilatör Beyaz',
    fiyat: '899,90 TL',
  ),
  Urun(
    gorsel:
      'https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/2000035027/2000035027_1_MC/9094371901490_1716460524860.jpg',
    isim: 'Kule Tipi Zaman Ayarlı Vantilatör',
    fiyat: '1.999,00 TL',
  ),
    Urun(
    gorsel:
        'https://koctas-img.mncdn.com/mnresize/600/600/productimages/2000025441/2000025441_1_MC/8800560840754_1683197676784.jpg',
    isim: 'Kule Tipi Kumandalı Vantilatör',
    fiyat: '2.999.00 TL',
  ),  Urun(
    gorsel:
        'https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5000919015/5000919015_1_MC/9102018674738_1717394470877.jpg',
    isim: 'Rubenis RBSR-95 30 Inch (76 Cm) Sanayi..',
    fiyat: '5.950,00 TL',
  ),  Urun(
    gorsel:
        'https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/2000035050/2000035050_2_MC/9103947857970_1717672302217.jpg',
    isim: '40 Cm Buharlı Vantilatör 3,2 Lt Su Hazneli',
    fiyat: '5,499,00 TL',
  ),
];

/// 3️⃣ Ürün kartları widget’ı
class UrunKaydirma extends StatelessWidget {
  final List<Urun> veri; 

  const UrunKaydirma({super.key, required this.veri});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: veri.length,
        separatorBuilder: (_, __) =>  SizedBox(width: 12),
        itemBuilder: (context, index) => _UrunKarti(urun: veri[index]),
      ),
    );
  }
}

// Tekil ürün kartı 
class _UrunKarti extends StatefulWidget {
  final Urun urun;

  const _UrunKarti({required this.urun});

  @override
  State<_UrunKarti> createState() => _UrunKartiState();
}

class _UrunKartiState extends State<_UrunKarti> {
    bool isFavori = false; 

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Görsel + kalp ikonu
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                     BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.network(
                  widget.urun.gorsel,
                  width: 160,
                  height: 140,
                  fit: BoxFit.cover,
                ),
              ),
               Positioned(
                top: 8,
                right: 8,
                child: IconButton(
                   icon: isFavori
      ? Icon(Icons.favorite, color: Colors.red)
      : Icon(Icons.favorite_border, color: Colors.grey),
  onPressed: () {
    setState(() {
      isFavori = !isFavori;
    });
  },
),


              ),
            ],
          ),
          // Ürün adı
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              widget.urun.isim,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
          // Fiyat
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              widget.urun.fiyat,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
//sepete eklediklerin bitiş

//BOTTOM NAVİGATİON BAR BAŞLANGIÇ




class BottomBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Theme(
        //bu theme kısmı buttona tıklayınca vuruntu efekti oluyordu gölge ckıyorud hafif onu kaldırmak için
        data: Theme.of(context).copyWith(
          splashFactory: NoSplash.splashFactory,
          highlightColor: Colors.transparent,
          splashColor: Colors.transparent,
          hoverColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onTap,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Color(0xFFEC6E00),
          unselectedItemColor: Colors.grey,
          backgroundColor: Colors.white,
          selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
          items: [
            _navBarItem(Icons.home, "Anasayfa", 0),
            _navBarItem(Icons.list, "Kategoriler", 1),
            _navBarItem(Icons.shopping_cart, "Sepetim", 2),
            _navBarItem(Icons.person, "Hesabım", 3),
            _navBarItem(Icons.location_on, "Mağazalar", 4),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _navBarItem(IconData icon, String label, int index) {
    final isSelected = currentIndex == index;
    return BottomNavigationBarItem(
      icon: Container(
        padding: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
        decoration: isSelected
            ? BoxDecoration(
                color: Color(0x1FEC6E00),
                borderRadius: BorderRadius.circular(10),
              )
            : null,
        child: Icon(icon),
      ),
      label: label,
    );
  }
}


//BOTTOM NAVİGAİTON BAR BİTİŞ

