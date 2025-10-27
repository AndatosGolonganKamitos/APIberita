import 'package:flutter/material.dart';
import 'package:berita/api_berita/berita_api.dart';
import 'package:berita/api_berita/berita_model.dart' as model;

void main() {
  runApp(const Berita());
}

class Berita extends StatelessWidget {
  const Berita({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Berita",
      home: const TampilanBerita(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TampilanBerita extends StatefulWidget {
  const TampilanBerita({super.key});

  @override
  State<TampilanBerita> createState() => _TampilanBeritaState();
}

class _TampilanBeritaState extends State<TampilanBerita> {
  late Future<List<model.Berita>> _beritaFuture;
  late ScrollController _scrollController;
  bool _showBackToTopButton = false;

  @override
  void initState() {
    super.initState();
    _beritaFuture = ApiService().fetchBerita();

    _scrollController = ScrollController()
      ..addListener(() {
        if (_scrollController.offset >= 300) {
          setState(() => _showBackToTopButton = true);
        } else {
          setState(() => _showBackToTopButton = false);
        }
      });
  }

  /// Fungsi untuk refresh data
  Future<void> _refreshData() async {
    setState(() {
      _beritaFuture = ApiService().fetchBerita();
    });
  }

  /// Fungsi untuk scroll ke atas
  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeIn,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Berita Guys"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: FutureBuilder<List<model.Berita>>(
        future: _beritaFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            final beritas = snapshot.data!;
            return RefreshIndicator(
              onRefresh: _refreshData,
              child: ListView.builder(
                controller: _scrollController,
                itemCount: beritas.length,
                itemBuilder: (context, index) {
                  final berita = beritas[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    child: ListTile(
                      leading: berita.img != null
                          ? Image.network(
                              berita.img!,
                              width: 100,
                              fit: BoxFit.cover,
                            )
                          : const Icon(Icons.image_not_supported),
                      title: Text(
                        berita.judul ?? "Tanpa Judul",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      subtitle: Text(
                        berita.deskripsi ?? "Tidak ada deskripsi.",
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  );
                },
              ),
            );
          } else {
            return const Center(child: Text("Data Tidak Tersedia"));
          }
        },
      ),
      floatingActionButton: _showBackToTopButton
          ? FloatingActionButton(
              onPressed: _scrollToTop,
              backgroundColor: Colors.blue,
              child: const Icon(Icons.arrow_upward),
            )
          : null,
    );
  }
}
