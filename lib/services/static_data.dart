import '../models/product.dart';
import '../models/user.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

class StaticData {
  static List<Product> products = [
    Product(
      id: '1',
      name: 'Hydrating Facial Serum',
      description: 'A lightweight, fast-absorbing serum that deeply hydrates and nourishes your skin for a healthy, radiant glow.',
      price: 49.99,
      images: [
        'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=400',
        'https://images.unsplash.com/photo-1571875257727-256c39da42af?w=400',
      ],
      category: 'Skincare',
      rating: 4.5,
      reviewCount: 128,
      inStock: true,
      brand: 'GlowCo',
    ),
    Product(
      id: '2',
      name: 'Matte Lipstick Collection',
      description: 'Long-lasting matte lipstick with rich pigmentation and comfortable wear. Available in 12 stunning shades.',
      price: 24.99,
      images: [
        'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=400',
        'https://images.unsplash.com/photo-1583241800963-4051f1473491?w=400',
      ],
      category: 'Makeup',
      rating: 4.7,
      reviewCount: 89,
      inStock: true,
      brand: 'ColorPop',
    ),
    Product(
      id: '3',
      name: 'Nourishing Hair Oil',
      description: 'Enriched with natural oils to strengthen, repair, and add shine to damaged hair. Perfect for all hair types.',
      price: 32.99,
      images: [
        'https://images.unsplash.com/photo-1571875257727-256c39da42af?w=400',
        'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=400',
      ],
      category: 'Haircare',
      rating: 4.3,
      reviewCount: 67,
      inStock: true,
      brand: 'NaturalLocks',
    ),
    Product(
      id: '4',
      name: 'Floral Eau de Parfum',
      description: 'A captivating floral fragrance with notes of rose, jasmine, and vanilla. Long-lasting and elegant.',
      price: 78.99,
      images: [
        'https://images.unsplash.com/photo-1541643600914-78b084683601?w=400',
        'https://images.unsplash.com/photo-1594035910387-fea47794261f?w=400',
      ],
      category: 'Fragrance',
      rating: 4.8,
      reviewCount: 156,
      inStock: true,
      brand: 'Essence',
    ),
    Product(
      id: '5',
      name: 'Professional Makeup Brushes',
      description: 'Set of 12 professional-grade makeup brushes with soft synthetic bristles. Perfect for beginners and pros.',
      price: 45.99,
      images: [
        'https://images.unsplash.com/photo-1512496015851-a90fb38ba796?w=400',
        'https://images.unsplash.com/photo-1583241800963-4051f1473491?w=400',
      ],
      category: 'Tools',
      rating: 4.6,
      reviewCount: 94,
      inStock: true,
      brand: 'ProTools',
    ),
    Product(
      id: '6',
      name: 'Anti-Aging Night Cream',
      description: 'Rich night cream with retinol and peptides to reduce fine lines and improve skin texture while you sleep.',
      price: 65.99,
      images: [
        'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=400',
        'https://images.unsplash.com/photo-1571875257727-256c39da42af?w=400',
      ],
      category: 'Skincare',
      rating: 4.4,
      reviewCount: 203,
      inStock: false,
      brand: 'AgelessBeauty',
    ),
  ];

  static User currentUser = User(
    id: 'user1',
    name: 'Sarah Johnson',
    email: 'sarah.johnson@email.com',
    favoriteProductIds: ['1', '4'],
  );

  static List<Order> orderHistory = [
    Order(
      id: 'order1',
      items: [
        CartItem(product: products[0], quantity: 1),
        CartItem(product: products[1], quantity: 2),
      ],
      totalAmount: 99.97,
      orderDate: DateTime.now().subtract(const Duration(days: 5)),
      status: OrderStatus.delivered,
      shippingAddress: '123 Beauty Street, Cosmetic City, BC 12345',
    ),
    Order(
      id: 'order2',
      items: [
        CartItem(product: products[3], quantity: 1),
      ],
      totalAmount: 78.99,
      orderDate: DateTime.now().subtract(const Duration(days: 12)),
      status: OrderStatus.delivered,
      shippingAddress: '123 Beauty Street, Cosmetic City, BC 12345',
    ),
  ];

  static List<Review> getProductReviews(String productId) {
    return [
      Review(
        id: 'r1',
        userName: 'Emma Wilson',
        rating: 5.0,
        comment: 'Amazing product! My skin feels so much better after using this.',
        date: DateTime.now().subtract(const Duration(days: 3)),
      ),
      Review(
        id: 'r2',
        userName: 'Lisa Chen',
        rating: 4.0,
        comment: 'Good quality, would recommend to friends.',
        date: DateTime.now().subtract(const Duration(days: 7)),
      ),
      Review(
        id: 'r3',
        userName: 'Maria Rodriguez',
        rating: 5.0,
        comment: 'Excellent value for money. Will definitely repurchase!',
        date: DateTime.now().subtract(const Duration(days: 10)),
      ),
    ];
  }
}