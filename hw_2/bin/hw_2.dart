
class Person {
   String name;
   String email;

  Person(this.name, this.email);
}

class Author extends Person {
  static int _counter = 1;
  int id;


auther (String name, String email) {
    super(name, email);
    id = _counter++,
}
}

class Book {
  String name;
  String isbn;
  int edition;
  Author author;

  Book(this.name, this.isbn, this.edition, this.author);
}

class Customer extends Person {
  List<Book> bookList = [];

  Customer(String name, String email) {
    super(name, email); 
  }

  void addBook(Book book) {
    bookList.add(book);
  }

  void printInformation() {
    print("Customer Name: $name");
    print("Customer Email: $email");
    print("Purchased Books:");

    for (var book in bookList) {
      print("--------------");
      print("Book Name: ${book.name}");
      print("ISBN: ${book.isbn}");
      print("Edition: ${book.edition}");
      print("Author Name: ${book.author.name}");
      print("Author Email: ${book.author.email}");
      print("Author ID: ${book.author.id}");
    }
  }
}
