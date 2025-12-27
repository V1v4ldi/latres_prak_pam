import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:latres/models/data_models.dart';
import 'package:latres/service/wrapper.dart';

class DataController {
  final Wrapper _wrapper;
  DataController(this._wrapper);

  Future<List<Amiibo>> getAll() async {
    final response = await _wrapper.fetchAll();

    if (response.statusCode != 200) {
      throw Exception("Gagal Fetch");
    }

    final Map<String, dynamic> data = jsonDecode(response.body);
    final amiiboData = data['amiibo'] as List;

    return amiiboData.map((e) => Amiibo.fromJson(e)).toList();
  }
}

class DataView extends ChangeNotifier {
  final DataController _controller;
  DataView(this._controller);

  bool isLoading = false;
  List<Amiibo> amiibo = [];

  Future<void> getAll() async {
    isLoading = true;
    notifyListeners();

    try {
      amiibo = await _controller.getAll();
    } catch (e) {
      throw Exception("Gagal Load Artikel: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
