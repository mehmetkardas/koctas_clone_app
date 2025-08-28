import 'package:flutter/material.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
    int selectedImageIndex = 0;
      int quantity = 1;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        backgroundColor: Color(0xFFEC6E00),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Pro Mp243x 23.8 1920x1080 100hz",
          style: const TextStyle(color: Colors.white, fontSize: 16,fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),      

      //bottombar  
      
bottomNavigationBar: Container(
  
    color: Colors.white,
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "5.109 TL",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        ElevatedButton(
          
          onPressed: () {
            // Sepete ekle işlemi
          },
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(),
            backgroundColor: Colors.green.shade500,
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
          ),
          child: Text("Sepete Ekle",style: TextStyle(color: Colors.white),),
        ),
      ],
    ),
  ),
      body: Column(
        children: [
          Expanded(child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                //ÜRÜN RESMİ VE GALERİ

               Container(
  height: 300,
  color: Colors.white, 
  child: Stack(
    children: [
      PageView.builder(
        itemCount: 8,
        onPageChanged: (index) {
          setState(() {
            selectedImageIndex = index;
          });
        },
        itemBuilder: (context, index) {
      
          final List<String> imageUrls = [
            'https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002011515/5002011515_1_MC/9342204739634_1736838083598.jpg',
            'https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002011515/5002011515_2_MC/9342205034546_1736838084020.jpg',
            'https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002011515/5002011515_2_MC/9342205034546_1736838084020.jpg',
            'https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002011515/5002011515_4_MC/9342268047410_1736838112831.jpg',
            'https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002011515/5002011515_5_MC/9342268014642_1736838112726.jpg',
            'https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002011515/5002011515_5_MC/9342268014642_1736838112726.jpg',
            'https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002011515/5002011515_7_MC/9342268080178_1736838112931.jpg',
            'https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002011515/5002011515_8_MC/9342267981874_1736838112634.jpg',
          ];

          return ClipRRect(
            borderRadius: BorderRadius.zero, // Köşe yuvarlama yok
            child: Image.network(
              imageUrls[index],
              width: double.infinity,
              height: double.infinity,
              
            ),
          );
        },
      ),

      // Favori butonu
      Positioned(
        top: 20,
        right: 20,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.favorite_border,
            color: Colors.grey,
          ),
        ),
      ),

      // Sayfa göstergeleri
      Positioned(
        bottom: 20,
        left: 0,
        right: 0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            8,
            (index) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selectedImageIndex == index
                    ? Colors.grey.shade800
                    : Colors.grey,
              ),
            ),
          ),
        ),
      ),
       // Ürün bilgileri
              
      

      

    ],
  ),
),
    Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "MSI Pro Mp243x 23.8 1920X1080 100Hz 1 ms (mprt) Hdmi Dp Ips Monitor",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Ürün Kodu:5002011515",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        // Fiyat bilgisi
                        Container(
                          height: 30,
                          padding:  EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Color(0xFFFFF7F1),
                           
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.circle, color: Colors.black, size: 8),
                              const SizedBox(width: 8),
                              Text(
                                "780,95 TL x 7 Aya Varan Taksit Seçenekleri",
                                style: const TextStyle(
                                  color: Color(0xFFEC6E00),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 8),
                        
                        // Adet seçimi
                        const Text(
                          'Adet',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          height: 45,
                          width: 165,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black12),
                          
                          ),
                          child: Row(
                            
                            children: [
                              IconButton(
                                onPressed: quantity > 1 ? () {
                                  setState(() {
                                    quantity--;
                                  });
                                } : null,
                                icon: const Icon(Icons.remove),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 27),
                                child: Text(
                                  quantity.toString(),
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    quantity++;
                                  });
                                },
                                icon: const Icon(Icons.add),
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Teslimat seçenekleri
                       Row(
  children: [
    Stack(
      children: [
        Container(
          height: 140,
          width: 200,
          padding: EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.green),
          ),
          child: Column(
            children: [
              CircleAvatar(
                minRadius: 10,
                maxRadius: 20,
                backgroundColor: Color(0xFFEC6E00),
                child: Icon(Icons.location_on, color: Colors.white),
              ),
              const SizedBox(height: 8),
              const Text(
                'Eve Teslim',
                
              ),
              const SizedBox(height: 4),
              Text(
                "17 Temmuz Perşembe günü tahmini kargoya veriliş tarihidir.",
                style: const TextStyle(fontSize: 12),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 2),
              const Text(
                'Ücretsiz Kargo',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),

        // Sağ üst köşeye yeşil daire içi beyaz tik KOYMAK İÇİN YAPTIM
        Positioned(
          top: -4,
          right: -4,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check,
              size: 17,
              color: Colors.white,
            ),
          ),
        ),
      ],
    ),

    const SizedBox(width: 15),

    Expanded(
      child: Container(
         height: 140,
          width: 200,
        padding:  EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: const Column(
          children: [
            Icon(Icons.store, color: Colors.grey),
            SizedBox(height: 8),
            Text(
              'Mağazadan Teslim Al',style: TextStyle(fontSize: 13),
             
            ),
            SizedBox(height: 4),
            Text(
              'Bu teslimat seçeneği uygun değil',
              style: TextStyle(fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    ),
  ],
),

                        
                        const SizedBox(height: 24),
                        
                        // Satıcı bilgisi
                        Container(
                          
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey[300]!),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                  Text.rich(
  TextSpan(
    children: [
      TextSpan(
        text: 'Satıcı: ',
        style: TextStyle(
          fontWeight: FontWeight.w400,
          color: Colors.black, 
        ),
      ),
      TextSpan(
        text: 'Ebrar Bilgisayar',
        style: TextStyle(
          fontWeight: FontWeight.w400,
          color: Colors.indigo 
        ),
      ),
    ],
  ),
),

                                    SizedBox(width: 2,),
                                       Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 4,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color.fromARGB(255, 3, 114, 7),
                                          ),
                                          child: Text(
                                            "10.0",
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                   
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                         SizedBox(height: 25,),
                        

                            //MAĞAZA STOK VE ÜRÜNÜ PAYLAŞ 



                            Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
           Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          
          padding:  EdgeInsets.all(12),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.grey,
          ),
          child: const Icon(Icons.location_on,size: 18, color: Colors.white),
        ),
        const SizedBox(height: 8),
        const Text(
          'Mağaza Stok Durumu',
          style: TextStyle(fontSize: 14),
        ),
      ],
    ),
    Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.grey,
          ),
          child: const Icon(Icons.share,size: 18, color: Colors.white),
        ),
        const SizedBox(height: 8),
        const Text(
          'Ürünü Paylaş',
          style: TextStyle(fontSize: 14),
        ),
      ],
    ),
  ],
),
SizedBox(height: 15,),
//diğer satıcılar kısmıı
Container(
  
  width: 200,
  padding: const EdgeInsets.all(12),
  decoration: BoxDecoration(
    border: Border.all(color: Colors.grey.shade300),
    
    color: Colors.white,
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Puan ve Satıcı
      Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: Color(0xFFEC6E00)
              
            ),
            child: const Text(
              '7.6',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 6),
          const Text(
            'Hızlı Stok',
            style: TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      const SizedBox(height: 12),

      // Tahmini teslimat
      const Text(
        'En geç 17 Temmuz\nPerşembe günü kargoda',
        style: TextStyle(fontSize: 12),
      ),
      const SizedBox(height: 12),

      // Fiyat
      const Text(
        '7.229,59 TL',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 12),

      // Sepete Ekle butonu
      SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            padding: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          child: const Text(
            'Sepete Ekle',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ),
    ],
  ),
),

//dropdown yerleri

Column(
  children: const [
    ExpansionTile(
      title: Text('Ürün Özellikleri'),
      children: [
        Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('Bu monitör, 100Hz yenileme hızı ve IPS panel teknolojisi ile net ve akıcı görüntü sunar.'),
        ),
      ],
    ),
    Divider(height: 1),

    ExpansionTile(
      title: Text('Değerlendirmeler (0)'),
      children: [
        Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('Henüz değerlendirme yapılmamış.'),
        ),
      ],
    ),
    Divider(height: 1),

    ExpansionTile(
      title: Text('Soru&Cevap'),
      children: [
        Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('Bu ürünle ilgli soru bulunmamaktadır.'),
        ),
      ],
    ),
    Divider(height: 1),

    ExpansionTile(
      title: Text('Taksit Seçenekleri'),
      children: [
        Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('3, 6 ve 9 taksit seçenekleri mevcuttur.'),
        ),
      ],
    ),
    Divider(height: 1),

    ExpansionTile(
      title: Text('İade ve Değişim Koşulları'),
      children: [
        Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('Ürün, 14 gün içinde iade veya değişim yapılabilir.'),
        ),
      ],
    ),
     ExpansionTile(
      title: Text('Daha fazla monitör'),
      children: [
        Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('Farklı modeller için ürün sayfamızı ziyaret edin.'),
        ),
      ],
    ),
    Divider(height: 1),
  ],
),
SizedBox(height: 25,),
//daha fazlası kısmı

Container(
  height: 40,

  child: Text("Benzer Ürünler 🧐",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
),
ProductListItem(image: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002011539/5002011539_2_MC/9342256382002_1736838104996.jpg", title: "Dell G15 5530 I7-13650hx 64gb 1tb Ssd 6gb Rtx4050 15.6 Fhd 165hz Ubuntu G1555301104u-64-", price: "49.719 TL"),
Divider(thickness: 1,),


ProductListItem(image: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002446537/5002446537_1_MC/9401804128306_1749553264711.png", title: "Asus Vivobook I5-13420h 8gb 512gb Ssd 15.6 Fhd W11p Taşınabilir Bilgisayar X1502va-nj871 009", price: "20.390 TL"),
Divider(thickness: 1,),


ProductListItem(image: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002378365/5002378365_1_MC/9389976551474_1747047885513.png", title: "Lenovo Thinkcentre Neo 50a 24 G5 I5-13420h 64gb 1tb Ssd 23.8 Fhd Fdos All In One Pc 12sc000ytr 005", price: "49.719 TL"),
Divider(thickness: 1,),


ProductListItem(image: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5001695485/5001695485_1_MC/9280361594930_1732525379470.jpg", title: "Lenovo Thinkcentre Neo 50a 24 Gen 5 I7-13620h 32gb 2tb M.2 Ssd 12sc000ktr Atl29 23.8 W11pro All In One Bilgisayar", price: "42.213,53 TL"),
Divider(thickness: 1,),



                        
                         SizedBox(height: 24),
                        
                        // Daha önce baktıklarım
                        const Text(
                          'Daha Önce Baktıkların',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        
                        UrunKaydirma(veri: urunler),
                        
                        
                      ],
                    ),
                  ),

                  
              ],
            ),
            
          ))
        ],
      ),
    );
  }
}


//ürün liste widget

class ProductListItem extends StatelessWidget {
  final String image;
  final String title;
  final String price;

  const ProductListItem({
    required this.image,
    required this.title,
    required this.price,

  });

  @override
  Widget build(BuildContext context) {
    return Container(
      
      child: Padding(
        
        padding: const EdgeInsets.all(2.0),
        child: Row(
          children: [
            Container(
              width: 125,
              height: 100,
              color: Colors.green,
            
              child: Image.network(
                image,
                fit: BoxFit.cover,
              
                
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,//taşınca nokta nokta koyuyuor
                  ),
                  const SizedBox(height: 8),
                  Text(
                    price,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Padding(
              padding: const EdgeInsets.only(top:55),
              child: Container(
                height: 30,
                width: 90,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.green),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top:4 ),
                  child: const Text(
                    textAlign: TextAlign.center,
                    'Ekle',
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//ürün kaydırma sepetimden aldım benzer yapı
class UrunKaydirma extends StatelessWidget {
  final List<Urun> veri; 

  const UrunKaydirma({super.key, required this.veri});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 290,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: veri.length,
        separatorBuilder: (_, __) =>  SizedBox(width: 12),
        itemBuilder: (context, index) => _UrunKarti(urun: veri[index]),
      ),
      
    );
  }
}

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
        'https://koctas-img.mncdn.com/mnpadding/300/300/ffffff/productimages/5000904726/5000904726_1_MC/9097402187826_1716901650181.jpg',
    isim: 'HP Hp Victus 15-fa1033nt 7n9v2ea02 I5-13500h 32gb 512ssd Rtx4050 15.6" Full hd Freedos Taşınabilir Bilgisayar',
    fiyat: '41.099  TL',
  ),
  Urun(
    gorsel:
        'https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002285793/5002285793_1_MC/9377685831730_1744621302256.jpg',
    isim: 'MSI Prestige 14 Ai+ Evo C2vmg-012tr Ultra 7 258v 32gb 1tb Ssd Intel Arc 14 Qhd+ Windows 11',
    fiyat: '55.209 TL',
  ),
  Urun(
    gorsel:
      'https://koctas-img.mncdn.com/mnpadding/1200/1200/ffffff/productimages/5002370539/5002370539_1_MC/9388827443250_1746619296991.jpg',
    isim: 'Asus Vivobook 16 Core 5 210h 16gb 512gb Ssd 6 Gb Rtx4050 144hz 16" Fdos Gaming V3607vu-rp288 001',
    fiyat: '44.090 TLL',
  ),
    Urun(
    gorsel:
        'https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002011553/5002011553_1_MC/9342213095474_1736838088126.png',
    isim: 'Dell G15 5530 I7-13650hx 64gb 1tb Ssd 6gb Rtx4050 15.6 Fhd 165hz Ubuntu G1555301104u-64-1',
    fiyat: '49.719 TLL',
  ),  Urun(
    gorsel:
        'https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002111581/5002111581_1_MC/9356816842802_1738825660368.jpg',
    isim: 'MSI Msi Thin 15 B12uc-1479xtr Intel Core I7 12650h 16gb 512gb Ssd Rtx3050 Freedos 15.6" Fhd 144hz Taşınabilir Bilgisayar',
    fiyat: '63.657,68 TL',
  ),  Urun(
    gorsel:
        'https://koctas-img.mncdn.com/mnpadding/300/300/ffffff/productimages/5000904720/5000904720_1_MC/9097393111090_1716901644861.jpg',
    isim: 'HP Hp 250 G10 8a539ea I5-1335u 8gb 512ssd Mx550 15.6" Fullhd Freedos Taşınabilir Bilgisayar',
    fiyat: '41.723,85 TL',
  ),
];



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
                top: 1,
                right: 1,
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
          
          const Spacer(), // Fiyat ile buton arasına boşluk bırakır
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              width: double.infinity,
              height: 36,
              child: OutlinedButton(
                onPressed: () {
                  // Sepete ekleme işlemi
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.green),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: Text(
                  'Sepete Ekle',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


