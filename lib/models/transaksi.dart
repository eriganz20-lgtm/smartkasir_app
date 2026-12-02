// Model entitas Transaksi Induk dan Rincian Detail Transaksi SmartKasir

// 1. MODEL TRANSAKSI INDUK (MASTER TRANSACTION)
class Transaksi {
  // ID unik transaksi (auto-increment di SQLite)
  final int? id;
  // Nomor faktur resmi (contoh: INV-20261119-001)
  final String nomorFaktur;
  // Waktu pencatatan transaksi format ISO 8601
  final String tanggalTransaksi;
  // ID staf kasir yang melayani (FK ke tabel karyawan)
  final int idKaryawan;
  // ID member pelanggan (FK ke tabel pelanggan, opsional)
  final int? idPelanggan;
  // Total kuantiti seluruh item yang dibeli
  final int totalItem;
  // Total nominal belanja tagihan akhir (Rp)
  final double totalBelanja;
  // Nominal uang yang diterima dari konsumen (Rp)
  final double nominalBayar;
  // Nominal uang kembalian (Rp)
  final double nominalKembali;
  // Cara pembayaran: 'TUNAI', 'QRIS', atau 'TRANSFER'
  final String metodePembayaran;
  // Status faktur: 'SELESAI' atau 'BATAL'
  final String statusTransaksi;
  // Nama kasir dan pelanggan untuk tampilan riwayat (hasil JOIN)
  final String? namaKaryawan;
  final String? namaPelanggan;

  const Transaksi({
    this.id,
    required this.nomorFaktur,
    required this.tanggalTransaksi,
    required this.idKaryawan,
    this.idPelanggan,
    required this.totalItem,
    required this.totalBelanja,
    required this.nominalBayar,
    required this.nominalKembali,
    required this.metodePembayaran,
    this.statusTransaksi = 'SELESAI',
    this.namaKaryawan,
    this.namaPelanggan,
  });

  // Serialisasi: objek Transaksi menjadi Map untuk INSERT SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nomor_faktur': nomorFaktur,
      'tanggal_transaksi': tanggalTransaksi,
      'id_karyawan': idKaryawan,
      'id_pelanggan': idPelanggan,
      'total_item': totalItem,
      'total_belanja': totalBelanja,
      'nominal_bayar': nominalBayar,
      'nominal_kembali': nominalKembali,
      'metode_pembayaran': metodePembayaran,
      'status_transaksi': statusTransaksi,
    };
  }

  // Deserialisasi: Map hasil SELECT menjadi objek Transaksi
  factory Transaksi.fromMap(Map<String, dynamic> map) {
    return Transaksi(
      id: map['id'] as int?,
      nomorFaktur: map['nomor_faktur'] as String,
      tanggalTransaksi: map['tanggal_transaksi'] as String,
      idKaryawan: map['id_karyawan'] as int,
      idPelanggan: map['id_pelanggan'] as int?,
      totalItem: map['total_item'] as int,
      totalBelanja: (map['total_belanja'] as num).toDouble(),
      nominalBayar: (map['nominal_bayar'] as num).toDouble(),
      nominalKembali: (map['nominal_kembali'] as num).toDouble(),
      metodePembayaran: map['metode_pembayaran'] as String,
      statusTransaksi: map['status_transaksi'] as String? ?? 'SELESAI',
      namaKaryawan: map['nama_karyawan'] as String?,
      namaPelanggan: map['nama_pelanggan'] as String?,
    );
  }
}

// 2. MODEL DETAIL TRANSAKSI (RINCIAN ITEM)
class DetailTransaksi {
  // ID unik baris rincian (auto-increment)
  final int? id;
  // ID transaksi induk (FK ke tabel transaksi)
  final int idTransaksi;
  // ID produk yang dibeli (FK ke tabel produk)
  final int idProduk;
  // Nama produk (snapshot saat transaksi)
  final String namaProduk;
  // Harga satuan (snapshot saat transaksi)
  final double hargaSatuan;
  // Kuantitas barang yang dibeli
  final int jumlahQty;
  // Subtotal baris (hargaSatuan * jumlahQty)
  final double subtotal;

  const DetailTransaksi({
    this.id,
    required this.idTransaksi,
    required this.idProduk,
    required this.namaProduk,
    required this.hargaSatuan,
    required this.jumlahQty,
    required this.subtotal,
  });

  // Serialisasi rincian ke Map SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'id_transaksi': idTransaksi,
      'id_produk': idProduk,
      'nama_produk': namaProduk,
      'harga_satuan': hargaSatuan,
      'jumlah_qty': jumlahQty,
      'subtotal': subtotal,
    };
  }

  // Deserialisasi baris SQLite ke objek DetailTransaksi
  factory DetailTransaksi.fromMap(Map<String, dynamic> map) {
    return DetailTransaksi(
      id: map['id'] as int?,
      idTransaksi: map['id_transaksi'] as int,
      idProduk: map['id_produk'] as int,
      namaProduk: map['nama_produk'] as String,
      hargaSatuan: (map['harga_satuan'] as num).toDouble(),
      jumlahQty: map['jumlah_qty'] as int,
      subtotal: (map['subtotal'] as num).toDouble(),
    );
  }
}
