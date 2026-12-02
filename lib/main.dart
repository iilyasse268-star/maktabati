import 'package:flutter/material.dart';

void main() {
  runApp(const MaktabatiApp());
}

class Book {
  final String title;
  final String author;
  final String price;
  final String desc;
  final String image;
  Book({required this.title, required this.author, required this.price, required this.desc, required this.image});
}

class MaktabatiApp extends StatelessWidget {
  const MaktabatiApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Maktabati',
      theme: ThemeData(primarySwatch: Colors.brown),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String search = "";
  final List<Book> books = [
    Book(title: "الأمير الصغير", author: "أنطوان دو سانت", price: "45 DH", desc: "قصة جميلة على الصداقة والحب، من أشهر الكتب في العالم.", image: "https://picsum.photos/200/300?random=1"),
    Book(title: "العادات الذرية", author: "جيمس كلير", price: "80 DH", desc: "كيفاش تبدل حياتك بعادات صغيرة كل نهار.", image: "https://picsum.photos/200/300?random=2"),
    Book(title: "أرض زيكولا", author: "عمرو عبد الحميد", price: "60 DH", desc: "رواية خيالية على أرض كيتعاملو فيها بالذكاء ماشي بالفلوس.", image: "https://picsum.photos/200/300?random=3"),
    Book(title: "فن اللامبالاة", author: "مارك مانسون", price: "70 DH", desc: "كتاب كيعلمك كيفاش تعيش مرتاح بلا ستريس.", image: "https://picsum.photos/200/300?random=4"),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = books.where((b) => b.title.contains(search)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text("Maktabati - مكتبتي")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (v) => setState(() => search = v),
              decoration: const InputDecoration(
                hintText: "قلب على كتاب...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, i) {
                final book = filtered[i];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: Image.network(book.image, width: 50, fit: BoxFit.cover),
                    title: Text(book.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("${book.author} - ${book.price}"),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(book: book)));
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final Book book;
  const DetailPage({super.key, required this.book});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.network(book.image, height: 250),
            const SizedBox(height: 20),
            Text(book.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("الكاتب: ${book.author}", style: const TextStyle(fontSize: 16)),
            Text("الثمن: ${book.price}", style: const TextStyle(fontSize: 18, color: Colors.green, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Text(book.desc, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.shopping_cart),
              label: const Text("اشري دابا"),
            ),
          ],
        ),
      ),
    );
  }
}