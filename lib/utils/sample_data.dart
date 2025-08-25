import '../models/product_model.dart';

class SampleData {
  static List<Map<String, dynamic>> getSampleProducts() {
    return [
      {
        'id': '1',
        'name': 'Wireless Bluetooth Headphones',
        'description': 'High-quality wireless headphones with noise cancellation and 30-hour battery life. Perfect for music lovers and professionals.',
        'price': 89.99,
        'imageUrl': 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400',
        'category': 'Electronics',
        'rating': 4.5,
        'reviews': 128,
        'inStock': true,
      },
      {
        'id': '2',
        'name': 'Smart Fitness Watch',
        'description': 'Advanced fitness tracker with heart rate monitoring, GPS, and water resistance. Track your workouts and health metrics.',
        'price': 199.99,
        'imageUrl': 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400',
        'category': 'Electronics',
        'rating': 4.3,
        'reviews': 89,
        'inStock': true,
      },
      {
        'id': '3',
        'name': 'Premium Coffee Maker',
        'description': 'Automatic coffee maker with programmable settings, thermal carafe, and built-in grinder. Perfect for coffee enthusiasts.',
        'price': 149.99,
        'imageUrl': 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=400',
        'category': 'Home & Kitchen',
        'rating': 4.7,
        'reviews': 256,
        'inStock': true,
      },
      {
        'id': '4',
        'name': 'Organic Cotton T-Shirt',
        'description': 'Comfortable and eco-friendly cotton t-shirt made from 100% organic materials. Available in multiple colors and sizes.',
        'price': 24.99,
        'imageUrl': 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400',
        'category': 'Clothing',
        'rating': 4.2,
        'reviews': 67,
        'inStock': true,
      },
      {
        'id': '5',
        'name': 'Portable Bluetooth Speaker',
        'description': 'Waterproof portable speaker with 360-degree sound and 20-hour battery life. Perfect for outdoor activities.',
        'price': 79.99,
        'imageUrl': 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=400',
        'category': 'Electronics',
        'rating': 4.4,
        'reviews': 156,
        'inStock': true,
      },
      {
        'id': '6',
        'name': 'Stainless Steel Water Bottle',
        'description': 'Insulated water bottle that keeps drinks cold for 24 hours or hot for 12 hours. BPA-free and eco-friendly.',
        'price': 34.99,
        'imageUrl': 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=400',
        'category': 'Home & Kitchen',
        'rating': 4.6,
        'reviews': 203,
        'inStock': true,
      },
      {
        'id': '7',
        'name': 'Wireless Charging Pad',
        'description': 'Fast wireless charging pad compatible with all Qi-enabled devices. Sleek design with LED indicator.',
        'price': 49.99,
        'imageUrl': 'https://images.unsplash.com/photo-1586953208448-b95a79798f07?w=400',
        'category': 'Electronics',
        'rating': 4.1,
        'reviews': 78,
        'inStock': true,
      },
      {
        'id': '8',
        'name': 'Yoga Mat Premium',
        'description': 'Non-slip yoga mat made from eco-friendly materials. Perfect thickness for comfort and stability during workouts.',
        'price': 39.99,
        'imageUrl': 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=400',
        'category': 'Sports',
        'rating': 4.8,
        'reviews': 134,
        'inStock': true,
      },
    ];
  }

  static List<ProductModel> getProductModels() {
    return getSampleProducts().map((data) => ProductModel.fromMap(data)).toList();
  }
}
