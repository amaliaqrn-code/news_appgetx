import 'package:flutter/material.dart';
import 'package:news_appgetx/data/article_dummy.dart';
import 'package:news_appgetx/data/category.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_appgetx/main.dart';
import 'package:news_appgetx/widgets/article_tile.dart';
import 'package:news_appgetx/widgets/featured_card.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  final searchController = TextEditingController();
  int pilihindex = 0;

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<String> kategori = dummyKategori;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "News App Amal",
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.notifications_none_rounded),
              tooltip: 'Notification',
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.logout_rounded),
              tooltip: 'Logout',
            ),
          )
        ],
      ),
      backgroundColor: MainApp.beige,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            "Hallo, selamat datang Amal, mau baca apa hari ini?",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: MainApp.navy,
            ),
          ),
          SizedBox(height: 20),
          TextField(
            controller: searchController,
            decoration: InputDecoration(
              filled: true,
              fillColor: MainApp.navy.withValues(alpha: 0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              hintText: 'Cari Berita...',
              prefixIcon: Icon(Icons.search_rounded),
              suffixIcon: IconButton(
                onPressed: () {},
                icon: Icon(Icons.tune_rounded),
                tooltip: 'Filter',
              ),
            ),
          ),
          SizedBox(height: 25),
          SizedBox(
            height: 45,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              primary: false,
              itemBuilder: (context, index) {
                final bool isSelected = pilihindex == index;
                return FilterChip(
                  selected: isSelected,
                  label: Text(
                    kategori[index],
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  onSelected: (selected) {
                    setState(() {
                      this.pilihindex = index;
                    });
                  },
                  showCheckmark: false,
                  selectedColor: MainApp.navy,
                  labelStyle: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isSelected
                        ? Colors.white
                        : MainApp.navy.withValues(alpha: 0.5),
                  ),
                  side: BorderSide(color: MainApp.navy.withValues(alpha: 0.1)),
                  backgroundColor: Colors.white10,
                );
              },
              separatorBuilder: (context, index) => SizedBox(width: 12),
              itemCount: kategori.length,
            ),
          ),
          SizedBox(height: 18),
          FeaturedCard(
            title: 'Berita terkini',
            subtitle: 'Berita terbaru dan paling terpopuler',
            onTap: () {},
          ),
          SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Terbaru',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: MainApp.navy,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'Lihat Semua ->',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: MainApp.navy,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (context, index) {
              final article = dummyArticle[index];
              return ArticleGridCard(
                article: article,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => 
                    ));
                },
              );
            },
          ),
        ],
      ),
    );
  }
}