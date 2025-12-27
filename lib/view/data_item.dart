import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:latres/controller/bookmark_controller.dart';
import 'package:latres/models/data_models.dart';
import 'package:latres/view/detail.dart';

class DataItem extends StatelessWidget {
  final Amiibo amiibo;
  const DataItem({super.key, required this.amiibo});

  @override
  Widget build(BuildContext context) {
    final bookmarkView = context.watch<BookmarkView>();
    final isFav = bookmarkView.isBookmarked(amiibo);

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Detail(amiibo: amiibo)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(amiibo.image, width: 60, height: 60, fit: BoxFit.cover),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(amiibo.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text("Game Series : ${amiibo.gameSeries}", 
                    style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: isFav ? Colors.red : Colors.grey,
              ),
              onPressed: () {
                bookmarkView.toggleBookmark(amiibo);
              },
            ),
          ],
        ),
      ),
    );
  }
}