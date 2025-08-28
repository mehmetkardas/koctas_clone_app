import 'package:flutter/material.dart';


class UrunListeleme extends StatefulWidget {
  const UrunListeleme({super.key});

  @override
  State<UrunListeleme> createState() => _UrunListelemeState();
}

class _UrunListelemeState extends State<UrunListeleme> {
     bool isFavori = false;

  int _currentIndex = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFEC6E00),
        leading: Padding(
          padding: const EdgeInsets.only(left: 8),
          child: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          ),
        ),
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(5),
          ),
          child: TextField(
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(bottom: 10),
              prefixIcon: Icon(Icons.search, color: Colors.grey.shade600),
              hintText: "Ürün, kategori veya marka ara",
              hintStyle: const TextStyle(fontSize: 14),
              border: InputBorder.none,
            ),
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Icon(Icons.qr_code_scanner, color: Colors.white),
          ),
        ],
      ),
  bottomNavigationBar: BottomNavigationBar(
  currentIndex: _currentIndex,  // Seçili olan icon
  onTap: (index) {
    setState(() {
      _currentIndex = index;
    });
  },
  selectedItemColor: Colors.orange,
  unselectedItemColor: Colors.grey,
  type: BottomNavigationBarType.fixed,
  items:  [
    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      label: 'Anasayfa',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.list),
      label: 'Kategoriler',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.shopping_cart),
      label: 'Sepetim',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person),
      label: 'Hesabım',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.store),
      label: 'Mağazalar',
    ),
  ],
),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                Text("Toplamda 12 ürün", style: TextStyle(fontSize: 16)),
                const Spacer(),
                const Icon(Icons.grid_view),
                const SizedBox(width: 10),
                const Text("Sırala"),
                const SizedBox(width: 10),
                const Icon(Icons.filter_list),
                const SizedBox(width: 5),
                const Text("Filtrele"),
              ],
            ),
          ),
          Expanded(
            child: GridView.count(
  crossAxisCount: 2,
  mainAxisSpacing: 8,
  crossAxisSpacing: 8,
  childAspectRatio: 0.62,
  padding:  EdgeInsets.all(8),
  children: [
   UrunKarti(
  resimUrl: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5000596229/5000596229_1_MC/9020214837298_1705921453438.jpg",
  baslik: "Beko Yeni Eco Inox Ankastre Set",
  fiyat: "22.794 TL",
),
UrunKarti(
  resimUrl: "https://koctas-img.mncdn.com/mnpadding/300/300/ffffff/productimages/5001838106/5001838106_1_MC/9310472503346_1735218103191.png",
  baslik: "Wuber Germany Pro Mini Kablosuz El Süpürgesi",
  fiyat: "599 TL",
),
UrunKarti(
  resimUrl: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5001209416/5001209416_1_MC/9169613848626_1750600830088.png",
  baslik: "LIGROUND OTO Güneşlik Isı Geçirmez Şemsiye",
  fiyat: "586,35 TL",
),
UrunKarti(
  resimUrl: "https://koctas-img.mncdn.com/mnpadding/300/300/ffffff/productimages/5000268945/5000268945_1_MC/8928718192690_1731096037602.jpg",
  baslik: "Philips 3'ü 1 Arada Fan & Isıtıcı & Temizleyici",
  fiyat: "24.499 TL",
),
UrunKarti(
  resimUrl: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002130464/5002130464_1_MC/9358393507890_1739347285631.jpg",
  baslik: "Erinöz Hot Mood Pro Kamp Sobası",
  fiyat: "18.500 TL",
),
UrunKarti(
  resimUrl: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5001785200/5001785200_1_MC/9296789766194_1734437099807.jpg",
  baslik: "Grundig Şarjlı Dik Süpürge Paspaslı",
  fiyat: "15.999 TL",
),
UrunKarti(
  resimUrl: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5000730964/5000730964_1_MC/9058421932082_1711346469088.jpg",
  baslik: "Tam Otomatik 4 Kişilik Çadır",
  fiyat: "5.535 TL",
),
UrunKarti(
  resimUrl: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5000028246/5000028246_1_MC/8868683612210_1684756963109.jpg",
  baslik: "Stanley Paslanmaz Çelik Termos 1.9 Lt",
  fiyat: "2.639,20 TL",
),
UrunKarti(
  resimUrl: "https://koctas-img.mncdn.com/mnresize/600/600/productimages/1000441367/1000441367_1_MC/8828110733362_1614868237787.jpg",
  baslik: "Orcamp Kamp Tencere Seti",
  fiyat: "1.900 TL",
),
UrunKarti(
  resimUrl: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5000845193/5000845193_1_MC/9082610253874_1715155298058.jpg",
  baslik: "Proxtech Premium 38 Parça Takım",
  fiyat: "1.100 TL",
),
UrunKarti(
  resimUrl: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/5002159396/5002159396_1_MC/9361004363826_1740384076709.jpg",
  baslik: "Yasomi Taşınabilir Cam Smoothie Blender",
  fiyat: "949 TL",
),
UrunKarti(
  resimUrl: "https://koctas-img.mncdn.com/mnpadding/600/600/ffffff/productimages/1000789099/1000789099_1_MC/9015878910002_1705299501081.jpg",
  baslik: "Grundig Mutfak Şefi KMP 8650 S",
  fiyat: "11.999 TL",
),

  ],
),

          ),
        ],
      ),
      
    );
  }
}

 class UrunKarti extends StatefulWidget {
  final String resimUrl;
  final String baslik;
  final String fiyat;

  const UrunKarti({
    super.key,
    required this.resimUrl,
    required this.baslik,
    required this.fiyat,
  });

  @override
  State<UrunKarti> createState() => _UrunKartiState();
}

class _UrunKartiState extends State<UrunKarti> {
  bool isFavori = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network(
                  widget.resimUrl,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: IconButton(
                    icon: Icon(
                      isFavori ? Icons.favorite : Icons.favorite_border,
                      color: isFavori ? Colors.red : Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        isFavori = !isFavori;
                      });
                    },
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.baslik,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.fiyat,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Kargo Bedava",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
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
