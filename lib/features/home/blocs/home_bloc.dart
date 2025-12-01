import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_event.dart';
import 'home_state.dart';
import '../repository/home_repository.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository repository;
  HomeBloc({required this.repository}) : super(HomeLoading()) {
    on<LoadVendors>((event, emit) async {
      emit(HomeLoading());
      try {
        final vendors = await repository.fetchVendors();
        emit(HomeLoaded(vendors));
      } catch (e) {
        emit(HomeError(e.toString()));
      }
    });
  }
}
