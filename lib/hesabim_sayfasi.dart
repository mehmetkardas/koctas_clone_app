import 'package:flutter/material.dart';


class HesabimSayfasi extends StatefulWidget {
  const HesabimSayfasi({super.key});

  @override
  State<HesabimSayfasi> createState() => _HesabimSayfasiState();
}

class _HesabimSayfasiState extends State<HesabimSayfasi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        leadingWidth: 150,
        leading: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 2, 1),
          child: Text("Hesabım",style: TextStyle(fontSize: 17,color: Colors.white,fontWeight: FontWeight.w600),),
        ),
        backgroundColor: Color(0xFFEC6E00),
      ),
      body:  Column(
          children: [
           
              
            

    // 🔽 AppBar altındaki karşılama bloğu
    Container(
      width: double.infinity,
      padding:  EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Hoşgeldiniz!",
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFFFFE0B2), 
                radius: 24,
                child:  Icon(
                  Icons.home_outlined,
                  color: Colors.deepOrange,
                ),
              ),
               SizedBox(width: 12),
              
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Text(
                    "Mehmet Kardaş", 
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 3,),
                  TextButton(
                    onPressed: () {
                    
                    },
                    style: TextButton.styleFrom(padding: EdgeInsets.zero,minimumSize: Size(0, 2),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,),//mehmet kardaş ve cıkıs yap daha yakın olsun diye
                    child:  Text(
                      "Çıkış Yap",
                      style: TextStyle(color: Colors.deepOrange),
                    ),
                  ),
                ],
              )
            ],
          )
        ],
      ),
    ),

    Container(  color: Colors.grey.shade100,height: 18,
) , Expanded(
      child: ListView.separated(
        itemCount: 14, // Liste eleman sayısı
        separatorBuilder: (context, index) => Divider(color: Colors.grey, thickness: 0.8),
        itemBuilder: (context, index) {
          // Örnek listeler:
          final List<String> titles = [
            "Siparişlerim",
            "Üyelik Bilgilerim",
            "İndirim Kuponlarım",
            "Favori Listelerim",
            "Satıcı Değerlendirmelerim",
            "Satıcı Sorularım",
            "Koçtaş Mesajlarım",
            "İadelerim / İptallerim",
            "Montaj / Keşif İadelerim",
            "Adres Bilgilerim",
            "Şifre İşlemlerim",
            "Koçtaş Kartım",
            "Kayıtlı Kartlarım",
             "Tercihlerim ",


          ];
          return ListTile(
            visualDensity: VisualDensity(vertical: -3),
            contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 0),
            title: Text(titles[index],style: TextStyle(fontSize: 14),),
            trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            onTap: () {},
          );
        },
      ),
    ),


  ],
),

          
        
        );
    
    
  }
}