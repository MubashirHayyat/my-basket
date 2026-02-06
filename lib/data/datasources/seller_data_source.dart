import '../models/seller_model.dart';
import '../../core/errors/failures.dart';

/// Seller data source interface
abstract class SellerDataSource {
  Future<SellerModel> getSellerById(String id);
}

/// Mock seller data source
class MockSellerDataSource implements SellerDataSource {
  // Mock sellers data
  final Map<String, SellerModel> _sellers = {
    'seller1': SellerModel(
      id: 'seller1',
      name: 'EcoStore Pro',
      description: 'Leading provider of sustainable reusable products',
      avatarUrl: 'https://i.pravatar.cc/150?img=1',
      rating: 4.8,
      reviewCount: 234,
      productCount: 45,
      location: 'San Francisco, CA',
      joinedDate: DateTime(2020, 1, 15),
      isVerified: true,
    ),
    'seller2': SellerModel(
      id: 'seller2',
      name: 'Green Living Co',
      description: 'Your one-stop shop for eco-friendly products',
      avatarUrl: 'https://i.pravatar.cc/150?img=2',
      rating: 4.6,
      reviewCount: 189,
      productCount: 32,
      location: 'Portland, OR',
      joinedDate: DateTime(2021, 3, 20),
      isVerified: true,
    ),
    'seller3': SellerModel(
      id: 'seller3',
      name: 'Sustainable Solutions',
      description: 'Quality reusable products for everyday life',
      avatarUrl: 'https://i.pravatar.cc/150?img=3',
      rating: 4.7,
      reviewCount: 156,
      productCount: 28,
      location: 'Seattle, WA',
      joinedDate: DateTime(2022, 5, 10),
      isVerified: false,
    ),
  };

  @override
  Future<SellerModel> getSellerById(String id) async {
    final seller = _sellers[id];
    if (seller == null) {
      throw ServerFailure('Seller not found: $id');
    }
    return seller;
  }
}

