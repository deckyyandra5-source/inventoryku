import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/inventory_cubit.dart';
import '../cubit/inventory_state.dart';
import '../models/inventory_model.dart';
import 'inventory_form_page.dart';

class InventoryListPage extends StatelessWidget {
  const InventoryListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6FA),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'InventoryKU',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: BlocBuilder<InventoryCubit, InventoryState>(
        builder: (context, state) {
          if (state is InventoryLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is InventoryError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                ),
              ),
            );
          }

          if (state is InventoryLoaded) {
            final List<InventoryModel> barangList =
                state.data;

                final totalBarang = barangList.length;

final totalStok = barangList.fold(
 0,
  (sum, item) => sum + item.stok,
);

            if (barangList.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: const [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 80,
                      color: Colors.indigo,
                    ),
                    SizedBox(height: 16),
                    Text(
                      "Belum ada data barang",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                await context
                   .read<InventoryCubit>()
                   .loadBarang();
              },
              child: Column(
                children: [
                  // UI/UX Baru: Card ringkasan total barang & stok
                  Container(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildSummaryCard(
                            icon: Icons.inventory,
                            label: "Total Barang",
                            value: totalBarang.toString(),
                            color: Colors.blueAccent,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildSummaryCard(
                            icon: Icons.layers,
                            label: "Total Stok",
                            value: totalStok.toString(),
                            color: Colors.teal,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // List barang - kode kamu tetap sama
                  Expanded(
                    child: ListView.builder(
                      padding:
                          const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      itemCount:
                          barangList.length,
                      itemBuilder:
                          (context, index) {
                        final barang =
                            barangList[index];

                        return Card(
                          elevation: 3,
                          margin:
                              const EdgeInsets.only(
                            bottom: 12,
                          ),
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                              18,
                            ),
                          ),
                          child: Padding(
                            padding:
                                const EdgeInsets.all(
                              12,
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 55,
                                  height: 55,
                                  decoration:
                                      BoxDecoration(
                                    color:
                                        Colors.indigo,
                                    borderRadius:
                                        BorderRadius
                                           .circular(
                                      14,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      barang.stok
                                         .toString(),
                                      style:
                                          const TextStyle(
                                        color:
                                            Colors
                                               .white,
                                        fontWeight:
                                            FontWeight
                                               .bold,
                                        fontSize:
                                            18,
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(
                                  width: 14,
                                ),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                           .start,
                                    children: [
                                      Text(
                                        barang
                                           .namaBarang,
                                        style:
                                            const TextStyle(
                                          fontWeight:
                                              FontWeight
                                                 .bold,
                                          fontSize:
                                              16,
                                        ),
                                      ),

                                      const SizedBox(
                                        height: 4,
                                      ),

                                      Text(
                                        barang
                                           .kategori,
                                        style:
                                            TextStyle(
                                          color: Colors
                                             .grey[600],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                PopupMenuButton<
                                    String>(
                                  onSelected:
                                      (value) async {
                                    if (value ==
                                        'edit') {
                                      await Navigator
                                         .push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              InventoryFormPage(
                                            barang:
                                                barang,
                                          ),
                                        ),
                                      );

                                      if (context
                                         .mounted) {
                                        context
                                           .read<
                                                InventoryCubit>()
                                           .loadBarang();
                                      }
                                    }

                                    if (value ==
                                        'hapus') {
                                      if (barang.id!=
                                          null) {
                                        await context
                                           .read<
                                                InventoryCubit>()
                                           .hapusBarang(
                                              barang
                                                 .id!,
                                            );
                                      }
                                    }
                                  },
                                  itemBuilder:
                                      (context) => [
                                    const PopupMenuItem(
                                      value:
                                          'edit',
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons
                                               .edit,
                                          ),
                                          SizedBox(
                                            width:
                                                8,
                                          ),
                                          Text(
                                            'Edit',
                                          ),
                                        ],
                                      ),
                                    ),
                                    const PopupMenuItem(
                                      value:
                                          'hapus',
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons
                                               .delete,
                                            color:
                                                Colors.red,
                                          ),
                                          SizedBox(
                                            width:
                                                8,
                                          ),
                                          Text(
                                            'Hapus',
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          }

          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),

      floatingActionButton:
          FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const InventoryFormPage(),
            ),
          );

          if (context.mounted) {
            context
               .read<InventoryCubit>()
               .loadBarang();
          }
        },
        icon: const Icon(Icons.add),
        label: const Text(
          "Tambah Barang",
        ),
      ),
    );
  }

  // Widget baru untuk UI ringkasan
  Widget _buildSummaryCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}