import 'package:flutter/material.dart';
import 'package:news_appgetx/main.dart';
import 'package:news_appgetx/page/home_page.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  static const Duration splashDuration = Duration(seconds: 3);

  Future<void> _Next() async {
    await Future<void>.delayed(splashDuration);
    // Munted menentukan kita masih dihalaman atau aplikasi itu apa ngga
    // kalo misalnya masih stay makahalaman ke berikutnya
    if(!mounted) return ;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (context) => HomePageScreen())
    );
  }

  // initState adalah sesuatu yang petama kali dijalankan 
  // Ketikapage dibuka atau diakses .Dan cuma di akses sekali saja

   @override
  void initState() {
    super.initState();
    _Next();
    
  }

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainApp.beige,
      // Safe area dipake kalo dipage nya ngga pake appBar
      body: SafeArea(child: Center(
        // dipake supaya gambarnya menjadi bulet
        child: ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: Image.asset("assets/images/logo.jpg",
          width: 160,
          height: 160,
          fit: BoxFit.cover,
          errorBuilder: (context, error, StackTrace){
            return Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: MainApp.navy.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(24)
              ),
              child: Icon(Icons.newspaper_rounded,
              size: 65,
              color: MainApp.navy,
              ),
            );
          }),
        ),
      )),
    );
  }
}