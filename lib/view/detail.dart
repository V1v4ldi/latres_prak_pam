import 'package:flutter/material.dart';
import 'package:latres/controller/bookmark_controller.dart';
import 'package:latres/models/data_models.dart';
import 'package:provider/provider.dart'
;

class Detail extends StatelessWidget {
  final Amiibo amiibo;

  const Detail({super.key, required this.amiibo});

  @override
  Widget build(BuildContext context) {
    // 1. Tambahkan watch untuk memantau perubahan pada BookmarkView
    final bookmarkView = context.watch<BookmarkView>();
    final isFav = bookmarkView.isBookmarked(amiibo);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Amiibo Details", 
          style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          // 2. Update IconButton untuk Bookmark
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border, 
              color: isFav ? Colors.redAccent : Colors.black54,
            ),
            onPressed: () {
              // 3. Panggil fungsi toggleBookmark
              bookmarkView.toggleBookmark(amiibo);
              
              // Opsional: Tambahkan feedback SnackBar
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(isFav ? "Dihapus dari Bookmark" : "Berhasil disimpan!"),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ... bagian Image dan Info lainnya tetap sama ...
            Center(
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    )
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    amiibo.image,
                    height: 200,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    amiibo.name,
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  _buildDetailRow("Amiibo Series", amiibo.amiiboSeries),
                  _buildDetailRow("Character", amiibo.character),
                  _buildDetailRow("Game Series", amiibo.gameSeries),
                  _buildDetailRow("Type", amiibo.type),
                  _buildDetailRow("Head", amiibo.head),
                  _buildDetailRow("Tail", amiibo.tail),
                  const SizedBox(height: 20),
                  const Text(
                    "Release Dates",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueAccent),
                  ),
                  const Divider(thickness: 1),
                  _buildDetailRow("Australia", amiibo.release.au ?? "-"),
                  _buildDetailRow("Europe", amiibo.release.eu ?? "-"),
                  _buildDetailRow("Japan", amiibo.release.jp ?? "-"),
                  _buildDetailRow("North America", amiibo.release.na ?? "-"),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          Text(value, style: const TextStyle(fontSize: 16, color: Colors.grey)),
        ],
      ),
    );
  }
}