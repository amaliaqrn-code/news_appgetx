// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_appgetx/main.dart';
import 'package:news_appgetx/models/article.dart';

class ArticleDetailPage extends StatelessWidget {
  const ArticleDetailPage({super.key, required this.article,});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Article ${article.title}", 
      style: GoogleFonts.poppins(
        fontSize: 18, 
        fontWeight: FontWeight.w600,
        ),),
        actions: [
          Padding(padding: EdgeInsets.all(18),
          child: IconButton(onPressed: (){}, icon: Icon(Icons.bookmark_add_rounded),
          tooltip: 'Simpan',),
          ),
        ],),
        body: SafeArea(child: ListView(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Container(
              height: 190,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(colors: 
                <Color>[
                  MainApp.navy,
                  MainApp.navy.withValues(alpha: 0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight
                ),
              ),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Padding(padding: 
                EdgeInsets.all(18),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: MainApp.beige.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: MainApp.beige.withValues(alpha: 0.25)),
                  ),
                  child: Text(
                    article.category, 
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.white, 
                      fontWeight: FontWeight.w800),
                      ),
                ),
                ),
              ),
            ),
            SizedBox(height: 12,),
            Text(article.title, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600, color: MainApp.navy, height: 15),),
            SizedBox(height: 10,),
            Row(
              children: [
                Icon(Icons.verified_rounded, color: MainApp.navy.withValues(alpha: 0.7),
                size: 18,),
                SizedBox(height: 16,),
                Expanded(child: Text('${article.source} ● ${article.time}',
                style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500,
                color: MainApp.navy.withValues(alpha: 0.7),),)) 
              ],
            )
          ],
        ))
    );
  }
}
