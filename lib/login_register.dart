import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:koctas_clone/anasayfa.dart';

class LoginRegisterSayfasi extends StatefulWidget {
  const LoginRegisterSayfasi({super.key});

  @override
  State<LoginRegisterSayfasi> createState() => _LoginRegisterSayfasiState();
}

class _LoginRegisterSayfasiState extends State<LoginRegisterSayfasi> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _sifreController = TextEditingController();

  bool _sifreGizli = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFEC6E00),
        title: Text(
          'Hesabım',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Giriş Yap',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 40),

                // E-posta alanı
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: 'E-posta',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Color(0xFFEC6E00)),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email alanı boş bırakılamaz';
                    }
                    if (!value.contains('@')) {
                      return 'Geçerli bir email adresi giriniz (\'@\' işareti eksik)';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 20),

                // Şifre alanı
                TextFormField(
                  controller: _sifreController,
                  obscureText: _sifreGizli,
                  decoration: InputDecoration(
                    labelText: 'Şifre',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Color(0xFFEC6E00)),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _sifreGizli ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          _sifreGizli = !_sifreGizli;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Şifre alanı boş bırakılamaz';
                    }
                    if (value.length < 5) {
                      return 'Şifre en az 5 karakter olmalıdır';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 16),

                // Şifremi Unuttum
                Align(
                  alignment: Alignment.center,
                  child: TextButton(
                    onPressed: () {
                      // Şifre sıfırlama işlemi
                    },
                    child: Text(
                      'Şifremi Unuttum',
                      style: TextStyle(
                        color: Colors.grey[600],
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 30),

                // Giriş Yap butonu
                Container(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // Form geçerli ise anasayfaya yönlendir
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => Anasayfa()),
                        );
                      }
                      // Hatalıysa validator mesajlarını gösterir ve sayfa geçmez
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[800],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Giriş Yap',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 30),

                // VEYA bölümü
                Row(
                  children: [
                    Expanded(child: Divider(color: Colors.grey[400])),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        'VEYA',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: Colors.grey[400])),
                  ],
                ),

                SizedBox(height: 10),

                // Google ile Giriş Yap
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 1),
                    image: DecorationImage(
                      image: NetworkImage(
                          "https://static.dezeen.com/uploads/2025/05/sq-google-g-logo-update_dezeen_2364_col_0-852x852.jpg"),
                    ),
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),

                SizedBox(height: 20),

                // Apple ile Giriş Yap
                Container(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      // Apple ile giriş işlemi
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.apple, color: Colors.white, size: 18),
                        SizedBox(width: 2),
                        Text(
                          'Apple ile Giriş Yap',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 30),

                // Üye Ol
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => UyeOlSayfasi()),
                    );
                  },
                  child: Text(
                    'Üye Ol',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
                    
                SizedBox(height: 20),
                Divider(),
                // Siparişimi Sorgula
                SiparisSorgulaWidget(),
                
                Divider(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Üye Ol sayfası
class UyeOlSayfasi extends StatefulWidget {
  const UyeOlSayfasi({super.key});

  @override
  State<UyeOlSayfasi> createState() => _UyeOlSayfasiState();
}

class _UyeOlSayfasiState extends State<UyeOlSayfasi> {
  final _formKey = GlobalKey<FormState>();
  final _adController = TextEditingController();
  final _soyadController = TextEditingController();
  final _emailController = TextEditingController();
  final _telefonController = TextEditingController();
  final _sifreController = TextEditingController();
  bool _musteriAydinlatmaKabul = false;
  bool _koctasAydinlatmaKabul = false;
  bool _sifreGizli = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Yeni Üyelik',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        centerTitle: false,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Ad alanı
              _buildTextField(
                controller: _adController,
                label: 'Ad',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ad alanı boş bırakılamaz';
                  }
                  if (value.length < 2) {
                    return 'Ad en az 2 karakter olmalıdır';
                  }
                  return null;
                },
              ),

              SizedBox(height: 20),

              // Soyad alanı
              _buildTextField(
                controller: _soyadController,
                label: 'Soyad',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Soyad alanı boş bırakılamaz';
                  }
                  if (value.length < 2) {
                    return 'Soyad en az 2 karakter olmalıdır';
                  }
                  return null;
                },
              ),

              SizedBox(height: 20),

              // Email alanı
              _buildTextField(
                controller: _emailController,
                label: 'Email',
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email alanı boş bırakılamaz';
                  }
                  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                    return 'Geçerli bir email adresi giriniz';
                  }
                  return null;
                },
              ),

              SizedBox(height: 20),

              // Cep Telefonu alanı
              _buildTextField(
                controller: _telefonController,
                label: 'Cep Telefonu',
                keyboardType: TextInputType.phone,
                hintText: '(5__) ___-____',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Telefon numarası boş bırakılamaz';
                  }
                  if (value.length < 10) {
                    return 'Geçerli bir telefon numarası giriniz';
                  }
                  return null;
                },
              ),

              SizedBox(height: 20),

              // Şifre alanı
              _buildTextField(
                controller: _sifreController,
                label: 'Şifre',
                obscureText: _sifreGizli,
                suffixIcon: IconButton(
                  icon: Icon(
                    _sifreGizli ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      _sifreGizli = !_sifreGizli;
                    });
                  },
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Şifre alanı boş bırakılamaz';
                  }
                  if (value.length < 6) {
                    return 'Şifre en az 6 karakter olmalıdır';
                  }
                  return null;
                },
              ),

              SizedBox(height: 30),

              // Müşteri Aydınlatma Metni
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    value: _musteriAydinlatmaKabul,
                    onChanged: (value) {
                      setState(() {
                        _musteriAydinlatmaKabul = value ?? false;
                      });
                    },
                    activeColor: Color(0xFFEC6E00),
                  ),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(fontSize: 12, color: Colors.black87),
                        children: [
                          TextSpan(
                            text: 'Müşteri Aydınlatma Metni',
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text:
                                ' kapsamında kimlik, iletişim, finansal işlem, anket verilerimin, müşteri memnuniyeti süreçlerinin yürütülmesi, internet sitesi üzerinden üyeliğimin alınması ve ürün ve hizmetlerin online kanallar üzerinden sunulması amaçları ile bulut ortamında muhafaza edilmesi kapsamında sunucuları yurt dışında bulunan SAP Deutschland SE & Co. KG, Microsoft Corporation, Google LLC., Amazon Web Services, Inc. ve Bazaarvoice Ltd. ile paylaşılması amacıyla işlenmesini kabul ediyorum.',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              // Koçtaş Yapı Marketleri Aydınlatma Metni
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    value: _koctasAydinlatmaKabul,
                    onChanged: (value) {
                      setState(() {
                        _koctasAydinlatmaKabul = value ?? false;
                      });
                    },
                    activeColor: Color(0xFFEC6E00),
                  ),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(fontSize: 12, color: Colors.black87),
                        children: [
                          TextSpan(text: 'Koçtaş Yapı Marketleri Tic. A.Ş. '),
                          TextSpan(
                            text: 'Aydınlatma Metni',
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text:
                                ' kapsamında yukarıda yer alan iletişim bilgilerime reklam, promosyon gibi doğrudan ve/veya dolaylı pazarlama süreçlerinin planlanması ve icrası amacıyla; Koçtaş ürün ve hizmetlerinin beğenilerime, kullanım alışkanlıklarıma ve ihtiyaçlarıma göre özelleştirilmesi amacıyla ticari elektronik ileti gönderilmesini, bilgilerimin bu amaçla kullanılmasını ve Koçtaş\'ın hizmet aldığı tedarikçilerle paylaşılmasını kabul ediyorum.',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 40),

              // Devam Et butonu
              Container(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      if (!_musteriAydinlatmaKabul || !_koctasAydinlatmaKabul) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Lütfen aydınlatma metinlerini kabul ediniz.'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      // Kayıt başarılı, Hesabım sayfasına yönlendir
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => Anasayfa()),
                        (route) => false,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[800],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Devam Et',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? hintText,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[600],
          ),
        ),
        SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          validator: validator,
          decoration: InputDecoration(
            hintText: hintText,
            suffixIcon: suffixIcon,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Color(0xFFEC6E00)),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.red),
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _adController.dispose();
    _soyadController.dispose();
    _emailController.dispose();
    _telefonController.dispose();
    _sifreController.dispose();
    super.dispose();
  }
}



//siparsiş sorgulamna



class SiparisSorgulaWidget extends StatefulWidget {
  @override
  _SiparisSorgulaWidgetState createState() => _SiparisSorgulaWidgetState();
}

class _SiparisSorgulaWidgetState extends State<SiparisSorgulaWidget> {
  bool isExpanded = false;
  bool emailSelected = true;

  final TextEditingController siparisNoController = TextEditingController();
  final TextEditingController emailOrPhoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Başlık
        ListTile(
          title: Text(
            "Siparişimi Sorgula",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          trailing: Icon(isExpanded ? Icons.expand_less : Icons.expand_more),
          onTap: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
        ),
        // İçerik
        if (isExpanded)
          Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16.0),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Üye olmadan verdiğiniz siparişi sorgulamak için lütfen sipariş numaranızla birlikte e-posta adresinizi veya telefon numaranızı giriniz.",
        style: TextStyle(fontSize: 13),
      ),
      SizedBox(height: 16),

      // 🔹 Sipariş No
      Text(
        "Sipariş No",
        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
      ),
      SizedBox(height: 6),
      TextField(
        controller: siparisNoController,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          isDense: true,
        ),
      ),
      SizedBox(height: 16),

      // 🔹 Radio Seçimi
      Row(
        children: [
          Radio<bool>(
            value: true,
            groupValue: emailSelected,
            onChanged: (val) => setState(() => emailSelected = val!),
          ),
          Text("E-posta"),
          Radio<bool>(
            value: false,
            groupValue: emailSelected,
            onChanged: (val) => setState(() => emailSelected = val!),
          ),
          Text("Cep Telefonu"),
        ],
      ),
      SizedBox(height: 8),

      // 🔹 E-posta veya Cep Telefonu
      Text(
        emailSelected ? "E-posta" : "Cep Telefonu",
        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
      ),
      SizedBox(height: 6),
      TextField(
        controller: emailOrPhoneController,
        keyboardType: emailSelected
            ? TextInputType.emailAddress
            : TextInputType.phone,
        inputFormatters: emailSelected
            ? []
            : [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
                _PhoneNumberFormatter(),
              ],
        decoration: InputDecoration(
          hintText: emailSelected ? null : "(5__) ___ __ __",
          border: OutlineInputBorder(),
          isDense: true,
        ),
      ),
      SizedBox(height: 16),

      // 🔹 Sorgula Butonu
      SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            // Sorgula işlemi
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey[800],
            padding: EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
          ),
          child: Text(
            "Sorgula",
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),
      ),
    ],
  ),
),

      ],
    );
  }
}

// 🔧 Telefon numarası formatlayıcı
class _PhoneNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var text = newValue.text;

    if (text.length > 10) text = text.substring(0, 10);
    final buffer = StringBuffer();

    if (text.isNotEmpty) buffer.write('(5');

    for (int i = 1; i < text.length; i++) {
      if (i == 3) buffer.write(') ');
      if (i == 6 || i == 8) buffer.write(' ');
      buffer.write(text[i]);
    }

    return TextEditingValue(
      text: buffer.toString(),
      selection:
          TextSelection.collapsed(offset: buffer.toString().length),
    );
  }
}
