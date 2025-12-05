import '../data/dataDummy.dart';
import '../models/modelBuku.dart';

class BookController {
  List<BookModel> books = bookData;

  void addBook(BookModel b) {
    books.add(b);
  }

  void editBook(int id, BookModel newBook) {
    int index = books.indexWhere((element) => element.id == id);
    if (index != -1) books[index] = newBook;
  }

  void deleteBook(int id) {
    books.removeWhere((e) => e.id == id);
  }

  void borrowBook(int id) {
    int index = books.indexWhere((b) => b.id == id);
    if (index != -1) {
      books[index].status = "Borrowed";
    }
  }


  void returnBook(int id) {
    int index = books.indexWhere((b) => b.id == id);
    if (index != -1) {
      books[index].status = "Available";
    }
  }
}

final BookController bookController = BookController();
