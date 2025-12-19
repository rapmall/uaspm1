import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  // ==================== SUPABASE CREDENTIALS ====================
  static const String baseUrl = 'PASTE_SUPABASE_URL_HERE';
  static const String apiKey = 'PASTE_ANON_KEY_HERE';
  static const bool useDummyData = false; // PASTIKAN false untuk gunakan Supabase
  
  // ==================== HEADERS ====================
  static Map<String, String> get headers {
    return {
      'apikey': apiKey,
      'Authorization': 'Bearer $apiKey',
      'Content-Type': 'application/json',
    };
  }
  
  // ==================== FETCH PRODUCTS ====================
  static Future<List<Product>> fetchProducts() async {
    try {
      print('🔄 Fetching products from Supabase...');
      
      final response = await http.get(
        Uri.parse('$baseUrl/products?select=*'),
        headers: headers,
      );

      print('📊 Response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        print('✅ Found ${data.length} products');
        
        return data.map((json) => Product.fromJson({
          'id': json['id']?.toString(),
          'name': json['name']?.toString() ?? '',
          'description': json['description']?.toString() ?? '',
          'price': _parsePrice(json['price']),
          'stock': json['stock'] is int ? json['stock'] : int.tryParse(json['stock'].toString()) ?? 0,
          'image_url': json['image_url']?.toString(),
          'category': json['category']?.toString() ?? 'Kasual',
          'created_at': json['created_at']?.toString() ?? DateTime.now().toIso8601String(),
          'updated_at': json['updated_at']?.toString() ?? DateTime.now().toIso8601String(),
        })).toList();
      } else {
        print('❌ API Error: ${response.statusCode} - ${response.body}');
        throw Exception('Gagal memuat produk. Status: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Fetch error: $e');
      throw Exception('Koneksi gagal. Cek internet atau API key.');
    }
  }
  
  // ==================== ADD PRODUCT ====================
  static Future<Product> addProduct(Product product) async {
  // Data yang akan dikirim ke Supabase
  final Map<String, dynamic> data = {
    'name': product.name,
    'description': product.description,
    'price': product.price is int ? product.price.toDouble() : product.price,
    'stock': product.stock,
    'image_url': product.image_url,
    'category': product.category,
    'created_at': product.created_at.toIso8601String(),
    'updated_at': product.updated_at.toIso8601String(),
  };

  // Debug: print data
  print('=== DATA KE SUPABASE ===');
  print('Price: ${data['price']} (tipe: ${data['price'].runtimeType})');
  print('Stock: ${data['stock']} (tipe: ${data['stock'].runtimeType})');
  print('=======================');

  try {
    final response = await http.post(
      Uri.parse('$baseUrl/products'),
      headers: {
        ...headers,
        'Prefer': 'return=representation',
      },
      body: json.encode(data),
    );

    if (response.statusCode == 201) {
      final result = json.decode(response.body)[0];
      return Product.fromJson(result);
    } else {
      print('ERROR RESPONSE: ${response.statusCode}');
      print('ERROR BODY: ${response.body}');
      throw Exception('Failed to add product: ${response.body}');
    }
  } catch (e) {
    print('ERROR CATCH: $e');
    throw e;
  }
}
  // ==================== UPDATE PRODUCT ====================
  static Future<Product> updateProduct(String id, Product product) async {
  final Map<String, dynamic> data = {
    'name': product.name,
    'description': product.description,
    'price': product.price is int ? product.price.toDouble() : product.price,
    'stock': product.stock,
    'image_url': product.image_url,
    'category': product.category,
    'updated_at': product.updated_at.toIso8601String(),
  };

  final response = await http.patch(  // ← UBAH INI MENJADI PATCH
    Uri.parse('$baseUrl/products?id=eq.$id'),
    headers: {
      ...headers,
      'Prefer': 'return=representation',
    },
    body: json.encode(data),
  );

  if (response.statusCode == 200 || response.statusCode == 204) {
    // Untuk update, return product yang dikirim (karena Supabase mungkin tidak return data)
    return product;
  } else {
    throw Exception('Failed to update product: ${response.body}');
  }
}
  
  // ==================== DELETE PRODUCT ====================
  static Future<void> deleteProduct(String id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/products?id=eq.$id'),
        headers: headers,
      );

      if (response.statusCode != 204) {
        throw Exception('Gagal hapus produk: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
  
  // ==================== HELPER FUNCTIONS ====================
  static double _parsePrice(dynamic price) {
    try {
      if (price == null) return 0.0;
      if (price is num) return price.toDouble();
      if (price is String) return double.tryParse(price) ?? 0.0;
      return 0.0;
    } catch (e) {
      return 0.0;
    }
  }
}