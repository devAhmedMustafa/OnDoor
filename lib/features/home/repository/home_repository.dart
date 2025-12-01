import '../models/vendor_preview.dart';

class HomeRepository {
  Future<List<VendorPreview>> fetchVendors() async {
    // return a small sample set for now
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      const VendorPreview(
        id: '1',
        name: 'Fast Eats',
        imageUrl: 'https://picsum.photos/200/200?1',
        rating: 4.5,
      ),
      const VendorPreview(
        id: '2',
        name: 'Green Salad',
        imageUrl: 'https://picsum.photos/200/200?2',
        rating: 4.2,
      ),
      const VendorPreview(
        id: '3',
        name: 'Pizza Corner',
        imageUrl: 'https://picsum.photos/200/200?3',
        rating: 4.7,
      ),
    ];
  }
}
