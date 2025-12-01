import 'package:flutter_bloc/flutter_bloc.dart';
import 'vendor_details_event.dart';
import 'vendor_details_state.dart';
import '../repository/vendor_repository.dart';
import '../models/menu_item.dart';

class VendorDetailsBloc extends Bloc<VendorDetailsEvent, VendorDetailsState> {
  final VendorRepository repository;
  List<MenuItem> _menu = [];

  VendorDetailsBloc({required this.repository}) : super(VendorLoading()) {
    on<LoadMenu>((event, emit) async {
      emit(VendorLoading());
      try {
        final vendor = await repository.fetchVendor(event.vendorId);
        _menu = vendor.menu;
        emit(VendorLoaded(vendor: vendor, filteredMenu: _menu));
      } catch (e) {
        emit(VendorError(e.toString()));
      }
    });

    on<FilterMenu>((event, emit) {
      final current = state;
      if (current is VendorLoaded) {
        final filtered =
            _menu
                .where(
                  (m) =>
                      m.name.toLowerCase().contains(event.query.toLowerCase()),
                )
                .toList();
        emit(VendorLoaded(vendor: current.vendor, filteredMenu: filtered));
      }
    });
  }
}
