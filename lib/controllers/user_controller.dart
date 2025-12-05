import '../models/modelUser.dart';
import '../models/modelPeminjaman.dart';
import '../models/modelBuku.dart';

class UserController {
  static UserModel? currentUser;

  static void register(
    String user,
    String pass, {
    String? nama,
    String? usia,
    String? gender,
    String? telp,
    String? email,
    String? alamat,
   
    
  }) {
    currentUser = UserModel(
      username: user,
      password: pass,
      nama: nama,
      usia: usia,
      gender: gender,
      telp: telp,
      email: email,
      alamat: alamat,
      
    );
  }
  
  static void logout() {
  currentUser = null;
}

  static bool login(String user, String pass) {
    if (currentUser == null) return false;
    return currentUser!.username == user &&
        currentUser!.password == pass;
  }
  
  static List<BookModel> lastOpened = [];

  static void addLastOpened(BookModel book) {
    lastOpened.removeWhere((b) => b.id == book.id);
    lastOpened.insert(0, book);

    if (lastOpened.length > 5) {
      lastOpened.removeLast();
    }
  }

  static List<PeminjamanModel> riwayatPinjam = [];

  static void addPinjam(PeminjamanModel data) {
    riwayatPinjam.add(data);}

  static void pinjamBuku(BookModel book) {
    book.status = "Borrowed";

    riwayatPinjam.add(
      PeminjamanModel(
        judul: book.judul,
        poster: book.poster,
      ),
    );
  }

  static void kembalikanBuku(BookModel book) {
    book.status = "Available";
  }

static List<Map<String, dynamic>> ulasanList = [];

static void tambahUlasan(String judul, String ulasan, double rating) {
  ulasanList.add({
    "judul": judul,
    "isi": ulasan,
    "rating": rating
  });
}

}

final userController = UserController();
