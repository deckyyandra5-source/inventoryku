import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/inventory_model.dart';
import '../services/inventory_service.dart';
import 'inventory_state.dart';

class InventoryCubit extends Cubit<InventoryState> {
  final InventoryService service =
      InventoryService();

  InventoryCubit()
      : super(InventoryInitial());

  Future<void> loadBarang() async {
    try {
      emit(InventoryLoading());

      final data =
          await service.getBarang();

      emit(
        InventoryLoaded(data),
      );
    } catch (e) {
      emit(
        InventoryError(
          e.toString(),
        ),
      );
    }
  }

  Future<void> tambahBarang(
    InventoryModel barang,
  ) async {
    try {
      await service.insertBarang(
        barang,
      );

      await loadBarang();
    } catch (e) {
      emit(
        InventoryError(
          e.toString(),
        ),
      );
    }
  }

  Future<void> editBarang(
    InventoryModel barang,
  ) async {
    try {
      await service.updateBarang(
        barang,
      );

      await loadBarang();
    } catch (e) {
      emit(
        InventoryError(
          e.toString(),
        ),
      );
    }
  }

  Future<void> hapusBarang(
    int id,
  ) async {
    try {
      await service.deleteBarang(
        id,
      );

      await loadBarang();
    } catch (e) {
      emit(
        InventoryError(
          e.toString(),
        ),
      );
    }
  }
}