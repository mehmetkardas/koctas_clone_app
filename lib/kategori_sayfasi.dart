import 'package:flutter/material.dart';
import 'package:koctas_clone/urun_listeleme.dart';

class KategoriSayfasi extends StatelessWidget {
  final List<Map<String, String>> kategoriler = [
    {
      "isim": "Yeni Ürünler",
      "resim": "https://cdn-icons-png.flaticon.com/512/709/709790.png"
    },
    {
      "isim": "Mobilya",
      "resim": "https://koctas-img.mncdn.com/static/2020/app/kategori_image/mobilya2020_r2.jpg"
    },
    {
      "isim": "Bahçe ve Balkon",
      "resim": "https://koctas-img.mncdn.com/static/2020/app/kategori_image/bahcebalkon2020_r2.jpg"
    },
    {
      "isim": "Isıtma ve Soğutma",
      "resim": "https://koctas-img.mncdn.com/static/2020/app/kategori_image/isitmasogutma2020_r2.jpg"
    },
    {
      "isim": "Banyo",
      "resim": "https://koctas-img.mncdn.com/static/2020/app/kategori_image/banyo2020_r2.jpg"
    },
    {
      "isim": "Mutfak",
      "resim": "https://koctas-img.mncdn.com/static/2020/app/kategori_image/mutfak2020_r2.jpg"
    },
    {
      "isim": "Dekorasyon",
      "resim": "https://koctas-img.mncdn.com/static/2020/app/kategori_image/dekorasyon2020_r2.jpg"
    },
    {
      "isim": "Aydınlatma ve Elektrik",
      "resim": "https://koctas-img.mncdn.com/static/2020/app/kategori_image/aydinlatmaelektrik2020_r2.jpg"
    },
    {
      "isim": "Ahşap ve İnşaat",
      "resim": "https://koctas-img.mncdn.com/static/2020/app/kategori_image/ahsapinsaat2020_r2.jpg"
    },

     {
      "isim": "Hırdavat El Aletleri ve Oto",
      "resim": "https://koctas-img.mncdn.com/static/2020/app/kategori_image/hirdavatelaletleri2020_r2.jpg"
    },

     {
      "isim": "Elektrikli El Aletleri",
      "resim": "https://koctas-img.mncdn.com/static/2020/app/kategori_image/Elektronik2020_r2.jpg"
    },

     {
      "isim": "Elektronik",
      "resim": "https://cdn-icons-png.flaticon.com/512/2355/2355204.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: ListView.separated(
        itemCount: kategoriler.length,
        separatorBuilder: (context, index) => Divider(
          color: Colors.grey,
          thickness: 0.8,
        
        ),
        itemBuilder: (context, index) {
          final kategori = kategoriler[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 8),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              leading: CircleAvatar(
                radius: 26,
                backgroundImage: NetworkImage(kategori["resim"]!),
                backgroundColor: Colors.grey.shade200,
              ),
              title: Text(
                kategori["isim"]!,
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
              ),
              trailing: Icon(Icons.chevron_right, color: Colors.grey.shade600),
              onTap: () {
 Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => UrunListeleme()),
    );              },
            ),
          );
        },
      ),
    );
  }
}
