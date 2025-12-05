class BookModel {
  int id;
  String judul;
  String abstrak;
  String penulis;
  String status; 
  double rating;
  String poster;
  String kategori;


  BookModel({
    required this.id,
    required this.judul,
    required this.abstrak,
    required this.penulis,
    required this.rating,
    required this.poster,
    required this.kategori,
    this.status = "Available",
  });
}
