import 'package:equatable/equatable.dart';

abstract class VendorDetailsEvent extends Equatable {
  const VendorDetailsEvent();
  @override
  List<Object?> get props => [];
}

class LoadMenu extends VendorDetailsEvent {
  final String vendorId;
  const LoadMenu(this.vendorId);
  @override
  List<Object?> get props => [vendorId];
}

class FilterMenu extends VendorDetailsEvent {
  final String query;
  const FilterMenu(this.query);
  @override
  List<Object?> get props => [query];
}
