import '../models/inventory_model.dart';

abstract class InventoryState {}

class InventoryInitial extends InventoryState {}

class InventoryLoading extends InventoryState {}

class InventoryLoaded extends InventoryState {
  final List<InventoryModel> data;

  InventoryLoaded(this.data);
}

class InventoryError extends InventoryState {
  final String message;

  InventoryError(this.message);
}