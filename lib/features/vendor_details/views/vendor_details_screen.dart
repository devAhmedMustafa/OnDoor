import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/vendor_details_bloc.dart';
import '../blocs/vendor_details_event.dart';
import '../blocs/vendor_details_state.dart';
import '../repository/vendor_repository.dart';
import '../models/menu_item.dart';
import '../../../core/widgets/custom_network_image.dart';

class VendorDetailsScreen extends StatefulWidget {
  final String vendorId;
  const VendorDetailsScreen({super.key, required this.vendorId});

  @override
  State<VendorDetailsScreen> createState() => _VendorDetailsScreenState();
}

class _VendorDetailsScreenState extends State<VendorDetailsScreen> {
  late VendorDetailsBloc _bloc;
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _bloc = VendorDetailsBloc(repository: VendorRepository());
    _bloc.add(LoadMenu(widget.vendorId));
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<VendorDetailsBloc>.value(
      value: _bloc,
      child: Scaffold(
        body: BlocBuilder<VendorDetailsBloc, VendorDetailsState>(
          builder: (context, state) {
            if (state is VendorLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is VendorError) {
              return Center(child: Text('Error: ${state.message}'));
            }
            if (state is VendorLoaded) {
              return CustomScrollView(
                slivers: [
                  SliverAppBar(
                    expandedHeight: 220,
                    pinned: true,
                    flexibleSpace: FlexibleSpaceBar(
                      title: Text(state.vendor.name),
                      background: CustomNetworkImage(
                        url: state.vendor.coverImage,
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: TextField(
                        controller: _searchCtrl,
                        onChanged: (val) => _bloc.add(FilterMenu(val)),
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.search),
                          hintText: 'Search menu',
                        ),
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final MenuItem item = state.filteredMenu[index];
                      return ListTile(
                        leading: SizedBox(
                          width: 64,
                          height: 64,
                          child: CustomNetworkImage(url: item.imageUrl),
                        ),
                        title: Text(item.name),
                        subtitle: Text(item.description ?? ''),
                        trailing: Text('\$${item.price.toStringAsFixed(2)}'),
                      );
                    }, childCount: state.filteredMenu.length),
                  ),
                ],
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
