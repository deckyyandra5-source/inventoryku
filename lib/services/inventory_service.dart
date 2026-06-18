import '../models/inventory_model.dart';

class InventoryService {
  // Singleton biar 1 service dipakai semua
  static final InventoryService _instance = InventoryService._internal();
  factory InventoryService() => _instance;
  InventoryService._internal();

  // Simulasi database local pakai List
  static final List<InventoryModel> _barangList = [];

  /// Ambil semua data barang
  /// Urutan terbaru di atas
  Future<List<InventoryModel>> getBarang() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List.from(_barangList.reversed);
  }

  /// Tambah barang baru
  /// Return 1 = sukses, 0 = gagal
  Future<int> insertBarang(InventoryModel barang) async {
    await Future.delayed(const Duration(milliseconds: 200));

    try {
      final newBarang = InventoryModel(
        id: DateTime.now().millisecondsSinceEpoch,
        namaBarang: barang.namaBarang,
        kategori: barang.kategori,
        stok: barang.stok,
      );

      _barangList.add(newBarang);
      return 1;
    } catch (e) {
      return 0; // gagal
    }
  }

  /// Update barang berdasarkan ID
  /// Return 1 = sukses, 0 = gagal/not found
  Future<int> updateBarang(InventoryModel barang) async {
    await Future.delayed(const Duration(milliseconds: 200));

    final index = _barangList.indexWhere((item) => item.id == barang.id);

    if (index!= -1) {
      _barangList[index] = barang;
      return 1;
    }
    return 0; // data tidak ditemukan
  }

  /// Hapus barang berdasarkan ID
  /// Return 1 = sukses, 0 = gagal/not found
  Future<int> deleteBarang(int id) async {
    await Future.delayed(const Duration(milliseconds: 200));

    final beforeLength = _barangList.length;
    _barangList.removeWhere((item) => item.id == id);

    return _barangList.length < beforeLength? 1 : 0;
  }

  /// Tutup koneksi DB - kosong karena ini simulasi List
  Future<void> closeDatabase() async {}
}