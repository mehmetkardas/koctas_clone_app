import 'package:flutter/material.dart';
import 'package:koctas_clone/product_detail.dart';

class SepetimSayfasi extends StatefulWidget {
  const SepetimSayfasi({super.key});

  @override
  State<SepetimSayfasi> createState() => _SepetimSayfasiState();
}

class _SepetimSayfasiState extends State<SepetimSayfasi> {
  // Ürün fiyatını tek bir yerden yönetmek için değişken
  final String productPrice = '5.109 TL';
  int quantity = 1;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFEC6E00),
        leadingWidth: 100,
          leading: Padding(
            padding: const EdgeInsets.fromLTRB(12,15,2,1),
            child: Text("Sepetim",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600,fontSize: 16),),
          ),
          actions: [Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Icon(Icons.delete,color: Colors.white,),
          )],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Üst navigasyon (Sepetim, Teslimat, Ödeme) - w2.jpg görselinden
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStepIndicator('Sepetim', Icons.shopping_cart, true),
                        _buildDottedLine(),
                        _buildStepIndicator('Teslimat', Icons.location_on, false),
                        _buildDottedLine(),
                        _buildStepIndicator('Ödeme', Icons.credit_card, false),
                      ],
                    ),

                    SizedBox(height: 45),

                    // Sepetim başlığı
                    Text(
                      'Sepetim',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 15),

                    // Satıcı Bilgisi
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: Row(
                        children: [
                          Text(
                            'Ebrar Bilgisayar',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(width: 8),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '10.0',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 8),

                    // Kargo Bedava
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                      
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.blue, size: 20),
                          SizedBox(width: 8),
                          Text(
                            'Kargo Bedava',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.blue[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 10),

                    // Ürün Kartı
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: Row(
                        children: [
                          // Ürün Resmi
                          GestureDetector(
                            onTap: () {
                               Navigator.push(
              context,
              MaterialPageRoute(builder: (context) =>  ProductDetailPage()),
            );
                            },
                            child: Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Image.network("https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002011515/5002011515_1_MC/9342204739634_1736838083598.jpg"),
                            ),
                          ),
                          SizedBox(width: 16),

                          // Ürün Bilgileri
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                         Navigator.push(
              context,
              MaterialPageRoute(builder: (context) =>  ProductDetailPage()),
            );
                                        },

                                        child: Text(
                                          'MSI Pro Mp243x 23.8 1920x1080 100hz 1ms  Hdmi Dp Ips Monitor',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        // Kaldır işlemi
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 8.0),
                                        child: Row(
                                          children: [
                                            Icon(Icons.close, color: Colors.grey[600], size: 18),
                                            SizedBox(width: 4),
                                            Text(
                                              'Kaldır',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8),

                                // Miktar ve Fiyat
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Miktar Seçici
                                    Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.grey[300]!),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          
                                          IconButton(
                                            onPressed: () {
                                              if (quantity > 1) {
                                                setState(() {
                                                  quantity--;
                                                });
                                              }
                                            },
                                            icon: Icon(Icons.remove, size: 16),
                                            constraints: BoxConstraints(
                                              minWidth: 32,
                                              minHeight: 32,
                                            ),
                                          ),

                                          Container(width: 1, height: 50, color: Colors.grey[300]),
                                          Container(
                                            padding: EdgeInsets.symmetric(horizontal: 12),
                                            child: Text(
                                              quantity.toString(),
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),

                                        Container(width: 1, height: 50, color: Colors.grey[300]),

                                          IconButton(
                                            onPressed: () {
                                              setState(() {
                                                quantity++;
                                              });
                                            },
                                            icon: Icon(Icons.add, size: 18),
                                            constraints: BoxConstraints(
                                              minWidth: 32,
                                              minHeight: 32,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Fiyat
                                    Expanded(
                                      
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 14),
                                        child: Text(
                                          productPrice,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                   

                    // Eve Teslim Bilgisi
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.orange[200]!),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Icon(
                              Icons.location_on,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Eve Teslim',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                Text(
                                  '17 Temmuz Perşembe günü tahmini kargoya verilişi tarihi',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[700],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.radio_button_checked,
                            color: Colors.orange,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 30),

                    // Sipariş Özeti
                    Text(
                      'Sipariş Özeti',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 18),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Ara Tutar (KDV dahil)',
                          style: TextStyle(fontSize: 15, color: Colors.black),
                        ),
                        Text(
                          productPrice,
                          style: TextStyle(fontSize: 15, color: Colors.black),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Kargo',
                          style: TextStyle(fontSize: 16, color: Colors.black87),
                        ),
                        Text(
                          'Ücretsiz',
                          style: TextStyle(fontSize: 16, color: Colors.green),
                        ),
                      ],
                    ),
                    SizedBox(height: 8,),
                    Container(
                      alignment: Alignment.center,
                      child: Text("+ İndirim Kodu Giriniz",style: TextStyle(color: Colors.grey.shade800),),
                      height: 25,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade400),
                      
                      

                    ),),
                    SizedBox(height: 30),

                    Text(
                      'İlgilendiğin Ürünler ve Benzerleri',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 16),

                    // Ürün Listesi
                    UrunKaydirma(veri: urunler),
                   

                    SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
          // Sabitlenecek kısım
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Column(
              children: [
                // Toplam Tutar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Toplam Tutar',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      productPrice,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                // Ödeme Adımına Devam Et Butonu
                Container(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {
                      // Ödeme sayfasına yönlendirme
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                      ),
                    ),
                    child: Text(
                      'Ödeme Adımına Devam Et',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
//yardım aldım iconlar için üstteki
  Widget _buildStepIndicator(String title, IconData icon, bool isActive) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isActive ? Colors.orange : Colors.grey[300],
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(
            icon,
            color: isActive ? Colors.white : Colors.grey[600],
            size: 20,
          ),
        ),
        SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            color: isActive ? Colors.black87 : Colors.grey[600],
            fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildDottedLine() {
    return Container(
      width: 40,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(5, (index) => Container(
          width: 4,
          height: 4,
          decoration: BoxDecoration(
            color: Colors.grey[400],
            shape: BoxShape.circle,
          ),
        )),
      ),
    );
  }

  
}


//Ürün kaydırma ana sayfadan aldım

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