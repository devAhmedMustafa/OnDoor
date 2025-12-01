import 'package:equatable/equatable.dart';
import '../models/vendor_preview.dart';

abstract class HomeState extends Equatable {
  const HomeState();
  @override
  List<Object?> get props => [];
}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<VendorPreview> vendors;
  const HomeLoaded(this.vendors);
  @override
  List<Object?> get props => [vendors];
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);
  @override
  List<Object?> get props => [message];
}
