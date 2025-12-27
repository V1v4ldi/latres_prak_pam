import 'package:flutter/material.dart';
import 'package:latres/view/bookmark.dart';
import 'package:provider/provider.dart';
import 'package:latres/controller/data_controller.dart';
import 'package:latres/models/data_models.dart';
import 'package:latres/view/data_item.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DataView>().getAll();
    });
  }

  @override
 Widget build(BuildContext context) {
  final amiiboView = context.watch<DataView>();

  final List<Widget> _pages = [
    _ContentList(
      isLoading: amiiboView.isLoading,
      data: amiiboView.amiibo,
      emptyMessage: "Belum ada data.",
    ),
    const BookmarkPage(),
  ];

  return Scaffold(
    appBar: AppBar(title: const Text("Nitendo Amiibo List")),
    body: _pages[_selectedIndex], 
      bottomNavigationBar: BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) => setState(() => _selectedIndex = index),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
        ],
      ),
    );
  }
}

class _ContentList extends StatelessWidget {
  final bool isLoading;
  final List<Amiibo> data;
  final String emptyMessage;

  const _ContentList({
    required this.isLoading,
    required this.data,
    required this.emptyMessage,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (data.isEmpty) {
      return Center(child: Text(emptyMessage));
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: data.length,
      itemBuilder: (context, index) {
        final item = data[index];
        return DataItem(amiibo: item);
      },
    );
  }
}