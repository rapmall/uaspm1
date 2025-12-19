import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;
  String? _error;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get error => _error;

  ProductProvider() {
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      _products = await ApiService.fetchProducts();
      _error = null;
    } catch (e) {
      _error = 'Gagal memuat produk: $e';
      // Untuk development, tambahkan data dummy jika API gagal
      _addDummyData();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _addDummyData() {
    _products = [
      Product(
        id: '1',
        name: 'Kemeja Floral',
        description: 'Kemeja wanita dengan motif floral yang elegan. Bahan katun premium yang nyaman dipakai seharian.',
        price: 199000,
        stock: 15,
        image_url: 'https://images.unsplash.com/photo-1562157873-818bc0726f68?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80',
        category: 'Kasual',
        created_at: DateTime.now().subtract(const Duration(days: 30)),
        updated_at: DateTime.now(),
      ),
      Product(
        id: '2',
        name: 'Kemeja Office',
        description: 'Kemeja formal untuk kantor dengan potongan slim fit. Cocok untuk meeting penting.',
        price: 299000,
        stock: 8,
        image_url: 'https://images.unsplash.com/photo-1586790170083-2f9ceadc732d?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80',
        category: 'Formal',
        created_at: DateTime.now().subtract(const Duration(days: 15)),
        updated_at: DateTime.now(),
      ),
      Product(
        id: '3',
        name: 'Kemeja Linen',
        description: 'Kemeja bahan linen nyaman untuk sehari-hari. Desain modern dengan warna soft pastel.',
        price: 249000,
        stock: 12,
        image_url: 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80',
        category: 'Kasual',
        created_at: DateTime.now().subtract(const Duration(days: 7)),
        updated_at: DateTime.now(),
      ),
      Product(
        id: '4',
        name: 'Kemeja Party',
        description: 'Kemeja untuk acara spesial dengan detail payet dan sequin. Cocok untuk pesta malam.',
        price: 399000,
        stock: 5,
        image_url: 'https://images.unsplash.com/photo-1539008835657-9e8e9680c956?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80',
        category: 'Party',
        created_at: DateTime.now().subtract(const Duration(days: 3)),
        updated_at: DateTime.now(),
      ),
      Product(
        id: '5',
        name: 'Kemeja Muslimah',
        description: 'Kemeja wanita muslimah dengan bahan terbaik. Desain modest dan elegan.',
        price: 279000,
        stock: 20,
        image_url: 'https://images.unsplash.com/photo-1586790170083-2f9ceadc732d?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80',
        category: 'Muslimah',
        created_at: DateTime.now().subtract(const Duration(days: 10)),
        updated_at: DateTime.now(),
      ),
    ];
  }

  Future<void> addProduct(Product product) async {
    _isLoading = true;
    notifyListeners();

    try {
      final newProduct = await ApiService.addProduct(product);
      _products.add(newProduct);
      _error = null;
    } catch (e) {
      _error = 'Gagal menambah produk: $e';
      throw e;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateProduct(String id, Product product) async {
  _isLoading = true;
  notifyListeners();

  try {
    final updatedProduct = await ApiService.updateProduct(id, product); // <- PERBAIKI
    final index = _products.indexWhere((p) => p.id == id); // <- PERBAIKI
    if (index != -1) {
      _products[index] = product;
    }
    _error = null;
  } catch (e) {
    _error = 'Gagal mengupdate produk: $e';
    throw e;
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}

  Future<void> deleteProduct(String id) async {
    _isLoading = true;
    notifyListeners();

    try {
      await ApiService.deleteProduct(id);
      _products.removeWhere((p) => p.id == id);
      _error = null;
    } catch (e) {
      _error = 'Gagal menghapus produk: $e';
      throw e;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Product getProductById(String id) {
    return _products.firstWhere((p) => p.id == id);
  }
}