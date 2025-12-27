import 'package:flutter/material.dart';
import 'package:latres/models/data_models.dart';

class BookmarkView extends ChangeNotifier {
  final List<Amiibo> _bookmarks = [];
  
  List<Amiibo> get bookmarks => _bookmarks;

  bool isBookmarked(Amiibo amiibo) {
    return _bookmarks.any((item) => item.head == amiibo.head);
  }

  void toggleBookmark(Amiibo amiibo) {
    if (isBookmarked(amiibo)) {
      _bookmarks.removeWhere((item) => item.head == amiibo.head);
    } else {
      _bookmarks.add(amiibo);
    }
    notifyListeners();
  }
}