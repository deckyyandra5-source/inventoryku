import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/inventory_cubit.dart';
import '../models/inventory_model.dart';

class InventoryFormPage extends StatefulWidget {
  final InventoryModel? barang;

  const InventoryFormPage({
    super.key,
    this.barang,
  });

  @override
  State<InventoryFormPage> createState() =>
      _InventoryFormPageState();
}

class _InventoryFormPageState
    extends State<InventoryFormPage> {
  final _formKey = GlobalKey<FormState>();

  final namaController = TextEditingController();
  final kategoriController = TextEditingController();
  final stokController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.barang != null) {
      namaController.text =
          widget.barang!.namaBarang;

      kategoriController.text =
          widget.barang!.kategori;

      stokController.text =
          widget.barang!.stok.toString();
    }
  }

  @override
  void dispose() {
    namaController.dispose();
    kategoriController.dispose();
    stokController.dispose();
    super.dispose();
  }

  Future<void> simpanData() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final barang = InventoryModel(
      id: widget.barang?.id,
      namaBarang: namaController.text,
      kategori: kategoriController.text,
      stok: int.parse(stokController.text),
    );

    if (widget.barang == null) {
      await context
          .read<InventoryCubit>()
          .tambahBarang(barang);
    } else {
      await context
          .read<InventoryCubit>()
          .editBarang(barang);
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.barang != null;

    return Scaffold(
      backgroundColor: const Color(0xffF4F6FA),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text(
          isEdit
              ? "Edit Barang"
              : "Tambah Barang",
        ),
      ),
      // UI/UX: Bungkus body biar bisa scroll + ada card
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // UI/UX: Icon + judul kecil di atas form
                    Row(
                      children: [
                        Icon(
                          isEdit ? Icons.edit_note : Icons.add_box,
                          size: 28,
                          color: Colors.indigo,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          isEdit ? "Edit Data Barang" : "Input Barang Baru",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Kode kamu mulai dari sini, 100% sama persis
                    TextFormField(
                      controller: namaController,
                      decoration: const InputDecoration(
                        labelText: "Nama Barang",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.inventory_2),
                      ),
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty) {
                          return "Nama barang wajib diisi";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: kategoriController,
                      decoration: const InputDecoration(
                        labelText: "Kategori",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.category),
                      ),
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty) {
                          return "Kategori wajib diisi";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: stokController,
                      keyboardType:
                          TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Stok",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.numbers),
                      ),
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty) {
                          return "Stok wajib diisi";
                        }

                        if (int.tryParse(value) ==
                            null) {
                          return "Harus berupa angka";
                        }

                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: simpanData,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          isEdit
                              ? "Update"
                              : "Simpan",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    // Kode kamu selesai
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}