import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../widgets/bottomNavbar.dart';
import '../widgets/bookCard.dart';
import '../controllers/controller.dart';
import '../controllers/user_controller.dart';
import '../models/modelBuku.dart';
import '../routes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _search = TextEditingController();
  List<BookModel> filtered = [];
  List<BookModel> carouselBooks = [];
  List<BookModel> lastAccessed = [];
  List<BookModel> recommended = [];
  List<BookModel> popular = [];

  @override
  void initState() {
    super.initState();
    filtered = List<BookModel>.from(bookController.books);
    _refreshCategories();
  }

  void _refreshCategories() {
    //Rekomendasi
    recommended = List<BookModel>.from(bookController.books);

    // Populer
    popular = List<BookModel>.from(
      bookController.books.where((b) => b.rating >= 4.5),
    )..sort((a, b) => b.rating.compareTo(a.rating));

    // Poster
    carouselBooks = List<BookModel>.from(popular);

    // History
    lastAccessed = UserController.lastOpened;
  }

  void doSearch(String q) {
    setState(() {
      if (q.isEmpty) {
        filtered = List<BookModel>.from(bookController.books);
      } else {
        final query = q.toLowerCase();

        filtered = bookController.books.where((b) {
          return b.judul.toLowerCase().contains(query) ||
              b.penulis.toLowerCase().contains(query) ||
              b.kategori.toLowerCase().contains(query);
        }).toList();
      }

      _refreshCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
        title: const Text(
          "MyLibraria",
          style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF898AC4),
      ),  

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search
            TextField(
              controller: _search,
              onChanged: doSearch,
              decoration: InputDecoration(
                hintText: "Cari buku...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Hasil Pencarian
            if (_search.text.isNotEmpty) ...[
              _sectionTitle("Hasil Pencarian"),

              if (filtered.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 12),
                  child: Text(
                    "Tidak ada hasil ditemukan...",
                    style: TextStyle(color: Colors.grey),
                  ),
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filtered.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 6,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.62,
                  ),
                  itemBuilder: (_, i) {
                    final b = filtered[i];
                    return BookCard(
                      book: b,
                      showRating: false,
                      onTap: () {
                        UserController.addLastOpened(b);
                        Navigator.pushNamed(
                          context,
                          Routes.detailBook,
                          arguments: b,
                        ).then((_) => setState(() {}));
                      },
                    );
                  },
                ),

              const SizedBox(height: 26),
            ] else ...[
              // poster
              _sectionTitle("Poster Rekomendasi"),
              CarouselSlider(
                items: carouselBooks.map((b) {
                  return GestureDetector(
                    onTap: () {
                      UserController.addLastOpened(b);
                      Navigator.pushNamed(
                        context,
                        Routes.detailBook,
                        arguments: b,
                      ).then((_) {
                        setState(() {
                          _refreshCategories();
                        });
                      });
                    },

                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        b.poster,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                }).toList(),
                options: CarouselOptions(
                  height: 180,
                  autoPlay: true, 
                  autoPlayInterval: const Duration(seconds: 4),
                  autoPlayAnimationDuration: const Duration(milliseconds: 800),
                  enlargeCenterPage: true, 
                  viewportFraction: 0.85, 
                  enableInfiniteScroll: true,
                ),
              ),
              const SizedBox(height: 26),

              _sectionTitle("Terakhir Diakses"),
              SizedBox(
                height: 120,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemCount: lastAccessed.length,
                  itemBuilder: (_, i) {
                    final b = lastAccessed[i];
                    return GestureDetector(
                      onTap: () {
                        UserController.addLastOpened(b);
                        Navigator.pushNamed(
                          context,
                          Routes.detailBook,
                          arguments: b,
                        ).then((_) {
                          setState(() {
                            _refreshCategories();
                          });
                        });
                      },

                      child: Container(
                        width: 240,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.asset(
                                b.poster,
                                width: 60,
                                height: 90,
                                fit: BoxFit.cover,
                                alignment: Alignment.centerLeft,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    b.judul,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    b.status,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 26),

              _sectionTitle("Rekomendasi"),
              SizedBox(
                height: 200,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemCount: recommended.length,
                  itemBuilder: (_, i) {
                    final b = recommended[i];
                    return GestureDetector(
                      onTap: () {
                        UserController.addLastOpened(b);
                        Navigator.pushNamed(
                          context,
                          Routes.detailBook,
                          arguments: b,
                        ).then((_) {
                          setState(() {
                            _refreshCategories();
                          });
                        });
                      },

                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          b.poster,
                          width: 150,
                          height: 200,
                          fit: BoxFit.cover,
                          alignment: const Alignment(0.8, 0.0),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 26),

              _sectionTitle("Populer"),
              SizedBox(
                height: 260,
                width: double.infinity,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemCount: popular.length,
                  itemBuilder: (_, i) {
                    final b = popular[i];
                    return BookCard(
                      compact: true,
                      width: 200,
                      book: b,
                      showRating: true,
                      showCategory: true,
                      onTap: () {
                        UserController.addLastOpened(b);
                        Navigator.pushNamed(
                          context,
                          Routes.detailBook,
                          arguments: b,
                        ).then((_) {
                          setState(() {
                            _refreshCategories();
                          });
                        });
                      },
                    );
                  },
                ),
              ),
            ],

            const SizedBox(height: 80),
          ],
        ),
      ),

      bottomNavigationBar: const CustomNavbar(currentIndex: 0),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, Routes.timeline),
        child: const Icon(Icons.library_add),
      ),
    );
  }

  Widget _sectionTitle(String t) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        t,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}
