class InventoryModel {
  final int? id;
  final String namaBarang;
  final String kategori;
  final int stok;

  InventoryModel({
    this.id,
    required this.namaBarang,
    required this.kategori,
    required this.stok,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'namaBarang': namaBarang,
      'kategori': kategori,
      'stok': stok,
    };
  }

  factory InventoryModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return InventoryModel(
      id: map['id'] as int?,
      namaBarang:
          map['namaBarang'] ?? '',
      kategori:
          map['kategori'] ?? '',
      stok: map['stok'] ?? 0,
    );
  }

  InventoryModel copyWith({
    int? id,
    String? namaBarang,
    String? kategori,
    int? stok,
  }) {
    return InventoryModel(
      id: id ?? this.id,
      namaBarang:
          namaBarang ?? this.namaBarang,
      kategori:
          kategori ?? this.kategori,
      stok: stok ?? this.stok,
    );
  }

  // ===== TAMBAHAN UI/UX BUAT DEVELOPER =====
  // Kode kamu di atas tetap 100%, ini cuma bonus biar enak dipake

  @override
  String toString() {
    return 'InventoryModel(id: $id, namaBarang: $namaBarang, kategori: $kategori, stok: $stok)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is InventoryModel &&
        other.id == id &&
        other.namaBarang == namaBarang &&
        other.kategori == kategori &&
        other.stok == stok;
  }

  @override
  int get hashCode =>
      id.hashCode ^ namaBarang.hashCode ^ kategori.hashCode ^ stok.hashCode;
}