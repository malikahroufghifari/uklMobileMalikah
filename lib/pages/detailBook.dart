import 'package:flutter/material.dart';
import '../models/modelBuku.dart';
import '../controllers/user_controller.dart';
import '../widgets/bottomNavbar.dart';

class DetailBookPage extends StatefulWidget {
  const DetailBookPage({super.key});

  @override
  State<DetailBookPage> createState() => _DetailBookPageState();
}

class _DetailBookPageState extends State<DetailBookPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final book = ModalRoute.of(context)!.settings.arguments as BookModel;

      UserController.addLastOpened(book);
    });
  }

  @override
  Widget build(BuildContext context) {
    final BookModel book =
        ModalRoute.of(context)!.settings.arguments as BookModel;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Detail Konten",
          style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF898AC4),
      ),

      bottomNavigationBar: const CustomNavbar(currentIndex: 1),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CARD HEADER
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.black12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // FOTO BUKU
                  Container(
                    width: 110,
                    height: 140,
                    color: Colors.grey[300],
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.asset(
                        book.poster,
                        fit: BoxFit.cover,
                        alignment: Alignment.centerLeft,
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  // INFO
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          book.judul,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          book.penulis,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                        ),

                        const SizedBox(height: 6),

                        // RATING
                        Row(
                          children: List.generate(5, (i) {
                            double star = i + 1;
                            return Icon(
                              book.rating >= star
                                  ? Icons.star
                                  : (book.rating >= star - 0.5
                                        ? Icons.star_half
                                        : Icons.star_border),
                              color: Colors.amber,
                              size: 20,
                            );
                          }),
                        ),

                        const SizedBox(height: 12),

                        // ulasan
                        SizedBox(
                          width: 160,
                          child: ElevatedButton(
                            onPressed: () {
                              _showUlasanDialog(context, book);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 10),
                            ),
                            child: const Text(
                              "Berikan Ulasan",
                              style: TextStyle(color: Colors.deepPurpleAccent),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // SINOPSIS
            const Text(
              "Sinopsis Buku",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              book.abstrak,
              textAlign: TextAlign.justify,
              style: const TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 20),

            // STATUS
            const Text(
              "Status",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  width: 175,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: book.status == "Available"
                        ? Colors.deepPurpleAccent
                        : Colors.white,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    book.status,
                    style: TextStyle(
                      color: book.status == "Available"
                          ? Colors.white
                          : Colors.deepPurpleAccent,
                    ),
                  ),
                ),

                SizedBox(
                  width: 175,
                  height: 30,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        if (book.status == "Available") {
                          // PINJAM
                          UserController.pinjamBuku(book);
                        } else {
                          // KEMBALIKAN
                          UserController.kembalikanBuku(book);
                        }
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            book.status == "Borrowed"
                                ? "Buku berhasil dipinjam!"
                                : "Buku berhasil dikembalikan!",
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: book.status == "Available"
                          ? Colors.deepPurpleAccent
                          : Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: Text(
                      book.status == "Available" ? "Pinjam" : "Kembalikan",
                      style: TextStyle(
                        color: book.status == "Available"
                            ? Colors.white
                            : Colors.deepPurpleAccent,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // ULASAN
  void _showUlasanDialog(BuildContext context, BookModel book) {
    final TextEditingController ulasanC = TextEditingController();
    double selectedRating = 0;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              title: Text("Ulasan untuk \"${book.judul}\""),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // PILIH RATING
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (i) {
                      return IconButton(
                        onPressed: () {
                          setState(() => selectedRating = i + 1);
                        },
                        icon: Icon(
                          i < selectedRating ? Icons.star : Icons.star_border,
                          color: Colors.amber,
                        ),
                      );
                    }),
                  ),

                  // INPUT ULASAN
                  TextField(
                    controller: ulasanC,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      hintText: "Tulis ulasan Anda...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  child: const Text("Batal"),
                  onPressed: () => Navigator.pop(context),
                ),
                ElevatedButton(
                  child: const Text("Kirim"),
                  onPressed: () {
                    if (selectedRating == 0 || ulasanC.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Isi ulasan & rating terlebih dahulu!"),
                        ),
                      );
                      return;
                    }

                    UserController.tambahUlasan(
                      book.judul,
                      ulasanC.text,
                      selectedRating,
                    );

                    Navigator.pop(context);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Ulasan berhasil dikirim!")),
                    );
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }
}
