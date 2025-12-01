import 'package:equatable/equatable.dart';
import '../models/vendor.dart';
import '../models/menu_item.dart';

abstract class VendorDetailsState extends Equatable {
  const VendorDetailsState();
  @override
  List<Object?> get props => [];
}

class VendorLoading extends VendorDetailsState {}

class VendorLoaded extends VendorDetailsState {
  final Vendor vendor;
  final List<MenuItem> filteredMenu;

  const VendorLoaded({required this.vendor, required this.filteredMenu});

  @override
  List<Object?> get props => [vendor, filteredMenu];
}

class VendorError extends VendorDetailsState {
  final String message;
  const VendorError(this.message);

  @override
  List<Object?> get props => [message];
}
