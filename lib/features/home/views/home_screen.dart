import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/home_bloc.dart';
import '../blocs/home_event.dart';
import '../blocs/home_state.dart';
import '../repository/home_repository.dart';
import '../models/vendor_preview.dart';
import '../../vendor_details/views/vendor_details_screen.dart';
import '../../../core/widgets/custom_network_image.dart';
import '../../../core/widgets/floating_cart_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = HomeBloc(repository: HomeRepository());
    _bloc.add(LoadVendors());
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  void _openVendor(VendorPreview v) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => VendorDetailsScreen(vendorId: v.id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        appBar: AppBar(title: const Text('Home')),
        body: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is HomeError) {
              return Center(child: Text('Error: ${state.message}'));
            }
            if (state is HomeLoaded) {
              return ListView.builder(
                itemCount: state.vendors.length,
                itemBuilder: (context, i) {
                  final v = state.vendors[i];
                  return ListTile(
                    onTap: () => _openVendor(v),
                    leading: SizedBox(
                      width: 64,
                      height: 64,
                      child: CustomNetworkImage(url: v.imageUrl),
                    ),
                    title: Text(v.name),
                    subtitle: Text('${v.rating ?? 0} ★'),
                  );
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
        floatingActionButton: const FloatingCartBar(),
      ),
    );
  }
}
