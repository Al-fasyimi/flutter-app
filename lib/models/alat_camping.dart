class AlatCamping {
  final String id;
  final String nama;
  final String kategori;
  final String deskripsi;
  final int hargaPerHari;
  final double rating;
  final int totalUlasan;
  final int stok;
  final List<String> gambar;
  final List<String> fitur;
  final String spesifikasi;
  final bool isPaket;
  final int? hargaPaketAsli;
  final bool isFavorit;

  AlatCamping({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.deskripsi,
    required this.hargaPerHari,
    required this.rating,
    required this.totalUlasan,
    required this.stok,
    required this.gambar,
    required this.fitur,
    required this.spesifikasi,
    this.isPaket = false,
    this.hargaPaketAsli,
    this.isFavorit = false,
  });

  AlatCamping copyWith({bool? isFavorit}) {
    return AlatCamping(
      id: id,
      nama: nama,
      kategori: kategori,
      deskripsi: deskripsi,
      hargaPerHari: hargaPerHari,
      rating: rating,
      totalUlasan: totalUlasan,
      stok: stok,
      gambar: gambar,
      fitur: fitur,
      spesifikasi: spesifikasi,
      isPaket: isPaket,
      hargaPaketAsli: hargaPaketAsli,
      isFavorit: isFavorit ?? this.isFavorit,
    );
  }
}

class ItemKeranjang {
  final AlatCamping alat;
  int jumlah;
  DateTime tanggalMulai;
  DateTime tanggalSelesai;

  ItemKeranjang({
    required this.alat,
    this.jumlah = 1,
    required this.tanggalMulai,
    required this.tanggalSelesai,
  });

  int get durasiHari {
    return tanggalSelesai.difference(tanggalMulai).inDays + 1;
  }

  int get subtotal => alat.hargaPerHari * jumlah * durasiHari;
}

class Pesanan {
  final String id;
  final List<ItemKeranjang> items;
  final int total;
  final DateTime tanggalPesan;
  final String status; // aktif, selesai, dibatalkan
  final String metodePembayaran;

  Pesanan({
    required this.id,
    required this.items,
    required this.total,
    required this.tanggalPesan,
    required this.status,
    required this.metodePembayaran,
  });
}

class Kategori {
  final String id;
  final String nama;
  final String icon; // emoji for simplicity
  final String gambarUrl;

  Kategori({required this.id, required this.nama, required this.icon, required this.gambarUrl});
}
