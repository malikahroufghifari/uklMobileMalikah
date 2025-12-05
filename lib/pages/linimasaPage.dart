import 'package:flutter/material.dart';
import '../controllers/controller.dart';
import '../models/modelBuku.dart';
import '../widgets/bottomNavbar.dart';
import '../widgets/bookCard.dart';
import '../routes.dart';

class TimelinePage extends StatefulWidget {
  const TimelinePage({super.key});

  @override
  State<TimelinePage> createState() => _TimelinePageState();
}

class _TimelinePageState extends State<TimelinePage> {
  String posterPath = '';
  String? titleError; // untuk error judul

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Linimasa",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => showAddEditModal(context),
          ),
        ],
        backgroundColor: const Color(0xFF898AC4),
      ),

      body: RefreshIndicator(
        onRefresh: () async => setState(() {}),
        child: bookController.books.isEmpty
            ? ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 200),
                  Center(child: Text("Belum ada buku di linimasa")),
                ],
              )
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: bookController.books.length,
                itemBuilder: (context, i) {
                  final book = bookController.books[i];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: BookCard(
                      book: book,
                      showRating: true,
                      showCategory: false,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          Routes.detailBook,
                          arguments: book,
                        ).then((_) => setState(() {}));
                      },
                      onEdit: () => showAddEditModal(context, edit: book),
                      onDelete: () => _tampilkanKonfirmasiHapus(context, book.id),
                    ),
                  );
                },
              ),
      ),

      bottomNavigationBar: const CustomNavbar(currentIndex: 1),
    );
  }

  void _tampilkanKonfirmasiHapus(BuildContext context, int idBuku) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Konfirmasi"),
        content: const Text("Yakin ingin menghapus buku ini?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Tidak"),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                bookController.deleteBook(idBuku);
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Buku berhasil dihapus")),
              );
            },
            child: const Text("Ya", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // === Modal Tambah & Edit Buku ===
  void showAddEditModal(BuildContext context, {BookModel? edit}) {
    final idController = TextEditingController(
      text: edit?.id.toString() ??
          (bookController.books.isEmpty
              ? '1'
              : (bookController.books.last.id + 1).toString()),
    );

    final title = TextEditingController(text: edit?.judul ?? '');
    final overview = TextEditingController(text: edit?.abstrak ?? '');
    final publisher = TextEditingController(text: edit?.penulis ?? '');
    final status = TextEditingController(text: edit?.status ?? 'Available');
    final rating = TextEditingController(text: edit?.rating.toString() ?? '4.0');
    final kategori = TextEditingController(text: edit?.kategori ?? "Fiksi");
    posterPath = edit?.poster ?? 'bookCover.png';

    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
            left: 16, right: 16, top: 24,
          ),
          child: SingleChildScrollView(
            child: StatefulBuilder(
              builder: (context, setSheetState) {
                void validateAndShowError() {
                  setSheetState(() {
                    if (title.text.trim().isEmpty) {
                      titleError = "Judul wajib diisi";
                    }
                  });
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 50, height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade400,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    Text(edit == null ? "Tambah Buku" : "Edit Buku",
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),

                    // === TextField Judul dengan error ===
                    TextField(
                      controller: title,
                      onChanged: (_) {
                        if (titleError != null) {
                          setSheetState(() => titleError = null);
                        }
                      },
                      decoration: InputDecoration(
                        labelText: "Judul",
                        errorText: titleError,
                      ),
                    ),

                    TextField(controller: overview, decoration: const InputDecoration(labelText: "Overview")),
                    TextField(controller: publisher, decoration: const InputDecoration(labelText: "Publisher")),
                    TextField(controller: status, decoration: const InputDecoration(labelText: "Status")),
                    TextField(controller: rating, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Rating (angka)")),

                    const SizedBox(height: 16),

                    // === Tombol Simpan & Batal ===
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            child: const Text("Simpan"),
                            onPressed: () {
                              if (title.text.trim().isEmpty) {
                                validateAndShowError();
                                return; // jangan tutup modal
                              }

                              final newBook = BookModel(
                                id: int.tryParse(idController.text) ??
                                    DateTime.now().millisecondsSinceEpoch,
                                judul: title.text.trim(),
                                abstrak: overview.text.trim(),
                                penulis: publisher.text.trim(),
                                status: status.text.trim(),
                                rating: double.tryParse(rating.text) ?? 4.0,
                                poster: posterPath,
                                kategori: kategori.text.trim(),
                              );

                              setState(() {
                                if (edit == null) {
                                  bookController.addBook(newBook);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Buku berhasil ditambahkan")),
                                  );
                                } else {
                                  bookController.editBook(edit.id, newBook);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Buku berhasil diperbarui")),
                                  );
                                }
                              });

                              Navigator.pop(ctx);
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            child: const Text("Batal"),
                            onPressed: () {
                              if (title.text.trim().isEmpty) {
                                validateAndShowError();
                                return; // jangan tutup modal
                              }
                              Navigator.pop(ctx);
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}
