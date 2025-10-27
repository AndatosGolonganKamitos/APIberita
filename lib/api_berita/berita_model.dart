class Berita {
  String? judul;
  String? deskripsi;
  String? img;

  Berita({
    required this.judul,
    this.deskripsi,
    this.img,
  });

  factory Berita.fromJson(Map<String, dynamic> json) {
    return Berita(
      judul: json['title'] ?? 'Tidak ada judul',
      deskripsi: json['description'] ?? 'Tidak ada deskripsi',
      img: json['image_url'] ?? '',
    );
  }
}
