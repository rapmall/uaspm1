import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/product_provider.dart';

class AddEditProductScreen extends StatefulWidget {
  final Product? product;

  const AddEditProductScreen({super.key, this.product});

  @override
  State<AddEditProductScreen> createState() => _AddEditProductScreenState();
}

final List<Map<String, String>> _localImages = [
  {
    'name': 'Kemeja Floral Pink',
    'fileName': 'kemeja_kasual_1.jpg',
    'category': 'Kasual'
  },
  {
    'name': 'Kemeja Linen Biru',
    'fileName': 'kemeja_kasual_2.jpg',
    'category': 'Kasual'
  },
  {
    'name': 'Kemeja Formal Putih',
    'fileName': 'kemeja_formal_1.jpg',
    'category': 'Formal'
  },
  {
    'name': 'Kemeja Formal Hitam',
    'fileName': 'kemeja_formal_2.jpg',
    'category': 'Formal'
  },
  {
    'name': 'Kemeja Party Emas',
    'fileName': 'kemeja_party_1.jpg',
    'category': 'Party'
  },
  {
    'name': 'Kemeja Muslimah Cream',
    'fileName': 'kemeja_muslimah_1.jpg',
    'category': 'Muslimah'
  },
];

class _AddEditProductScreenState extends State<AddEditProductScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _priceController;
  late TextEditingController _stockController;
  late TextEditingController _image_urlController;
  late String _selectedCategory;

  String? _selectedImageFile;

  final List<String> _categories = ['Kasual', 'Formal', 'Party', 'Muslimah'];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.product?.name ?? '');
    _descriptionController =
        TextEditingController(text: widget.product?.description ?? '');
    _priceController = TextEditingController(
        text: widget.product?.price.toString() ?? '');
    _stockController =
        TextEditingController(text: widget.product?.stock.toString() ?? '');
    _image_urlController =
        TextEditingController(text: widget.product?.image_url ?? '');
    _selectedCategory = widget.product?.category ?? _categories[0];
    
    print('🔄 initState: _selectedCategory = "$_selectedCategory"');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _image_urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.product != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Produk' : 'Tambah Produk'),
        centerTitle: true,
        actions: [
          if (isEditing)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                if (widget.product != null) {
                  _confirmDelete(context, widget.product!);
                }
              },
            ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.purple.shade50,
              Colors.deepPurple.shade50,
            ],
          ),
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Image Preview
                _buildImagePreview(),
                const SizedBox(height: 20),

                // Product Name
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Nama Produk',
                    prefixIcon: const Icon(Icons.shopping_bag, color: Colors.purple),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.purple, width: 2),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Nama produk wajib diisi';
                    }
                    if (value.length < 3) {
                      return 'Nama produk minimal 3 karakter';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Description
                TextFormField(
                  controller: _descriptionController,
                  decoration: InputDecoration(
                    labelText: 'Deskripsi',
                    prefixIcon: const Icon(Icons.description, color: Colors.purple),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.purple, width: 2),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Deskripsi wajib diisi';
                    }
                    if (value.length < 10) {
                      return 'Deskripsi minimal 10 karakter';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Price and Stock Row
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _priceController,
                        decoration: InputDecoration(
                          labelText: 'Harga (Rp)',
                          prefixIcon: const Icon(Icons.attach_money, color: Colors.green),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Colors.green, width: 2),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Harga wajib diisi';
                          }
                          final price = double.tryParse(value);
                          if (price == null) {
                            return 'Harga harus angka';
                          }
                          if (price <= 0) {
                            return 'Harga harus lebih dari 0';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        controller: _stockController,
                        decoration: InputDecoration(
                          labelText: 'Stok',
                          prefixIcon: const Icon(Icons.inventory, color: Colors.blue),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Colors.blue, width: 2),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Stok wajib diisi';
                          }
                          final stock = int.tryParse(value);
                          if (stock == null) {
                            return 'Stok harus angka';
                          }
                          if (stock < 0) {
                            return 'Stok tidak boleh negatif';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Image URL
                TextFormField(
                  controller: _image_urlController,
                  decoration: InputDecoration(
                    labelText: 'URL Gambar (opsional)',
                    prefixIcon: const Icon(Icons.image, color: Colors.purple),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.purple, width: 2),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    hintText: 'https://example.com/image.jpg',
                  ),
                  onChanged: (value) {
                    setState(() {});
                  },
                ),
                const SizedBox(height: 16),

                // Category
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.category, color: Colors.purple, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Kategori',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.purple,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _categories.map((category) {
                            final isSelected = category == _selectedCategory;
                            return ChoiceChip(
                              label: Text(category),
                              selected: isSelected,
                              selectedColor: Colors.purple,
                              labelStyle: TextStyle(
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                              onSelected: (selected) {
                                setState(() {
                                  _selectedCategory = category;
                                  print('✅ Category selected: "$category"');
                                });
                              },
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),

                // Pilih Gambar dari Assets
const SizedBox(height: 16),
Card(
  elevation: 2,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.photo_library, color: Colors.purple, size: 20),
            SizedBox(width: 8),
            Text(
              'Pilih Gambar dari Galeri',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        
        // Grid gambar
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.8,
          ),
          itemCount: _localImages
              .where((img) => img['category'] == _selectedCategory)
              .length,
          itemBuilder: (context, index) {
            final filteredImages = _localImages
                .where((img) => img['category'] == _selectedCategory)
                .toList();
            final image = filteredImages[index];
            
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedImageFile = image['fileName'];
                  _image_urlController.text = ''; // Reset URL
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _selectedImageFile == image['fileName']
                        ? Colors.purple
                        : Colors.grey.shade300,
                    width: _selectedImageFile == image['fileName'] ? 3 : 1,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/images/${image['fileName']}',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            );
          },
        ),
        
        // Opsi: Tidak pakai gambar
        const SizedBox(height: 12),
        CheckboxListTile(
          title: const Text('Tidak pakai gambar'),
          value: _selectedImageFile == null && _image_urlController.text.isEmpty,
          onChanged: (value) {
            setState(() {
              if (value == true) {
                _selectedImageFile = null;
                _image_urlController.text = '';
              }
            });
          },
          controlAffinity: ListTileControlAffinity.leading,
        ),
      ],
    ),
  ),
),

                const SizedBox(height: 30),

                // Submit Button
                Consumer<ProductProvider>(
                  builder: (context, provider, child) {
                    return ElevatedButton(
                      onPressed: provider.isLoading
                          ? null
                          : () => _saveProduct(context),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: Colors.purple,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 4,
                      ),
                      child: provider.isLoading
                          ? const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                ),
                                SizedBox(width: 12),
                                Text('Menyimpan...'),
                              ],
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(isEditing ? Icons.save : Icons.add_circle),
                                const SizedBox(width: 10),
                                Text(
                                  isEditing ? 'Simpan Perubahan' : 'Tambah Produk',
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ],
                            ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImagePreview() {
    final image_url = _image_urlController.text;
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.grey.shade100,
        ),
        child: image_url.isNotEmpty
            ? ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  image_url,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.broken_image,
                            size: 64,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Gambar tidak dapat dimuat',
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    );
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                        color: Colors.purple,
                      ),
                    );
                  },
                ),
              )
            : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.photo_camera,
                      size: 64,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Preview Gambar',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Masukkan URL gambar di atas',
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Future<void> _saveProduct(BuildContext context) async {
    // ========== DEBUG PRINT ==========
    print('🔍 DEBUG: _saveProduct called');
    print('🔍 _selectedCategory = "$_selectedCategory"');
    print('🔍 _categories = $_categories');
    // =================================

    if (_formKey.currentState!.validate()) {
      print('✅ Form validation PASSED');
      
      final product = Product(
      id: widget.product?.id,
      name: _nameController.text,
      description: _descriptionController.text,
      price: double.parse(_priceController.text),
      stock: int.parse(_stockController.text),
      // Prioritaskan gambar dari assets, baru URL
      image_url: _selectedImageFile ?? 
                (_image_urlController.text.isNotEmpty ? _image_urlController.text : null),
      category: _selectedCategory,
      created_at: widget.product?.created_at ?? DateTime.now(),
      updated_at: DateTime.now(),
    );

      print('📦 Product created: ${product.name}, Category: ${product.category}');

      try {
        final provider = Provider.of<ProductProvider>(context, listen: false);
        if (widget.product != null) {
          print('🔄 Updating product...');
          await provider.updateProduct(widget.product!.id!, product);
          _showSuccessSnackbar('Produk berhasil diperbarui');
        } else {
          print('➕ Adding new product...');
          await provider.addProduct(product);
          _showSuccessSnackbar('Produk berhasil ditambahkan');
        }
        if (mounted) {
          Navigator.pop(context);
        }
      } catch (e) {
        print('❌ Error: $e');
        _showErrorSnackbar('Error: $e');
      }
    } else {
      print('❌ Form validation FAILED');
    }
  }

  void _confirmDelete(BuildContext context, Product product) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Produk'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.delete_forever,
              size: 48,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              'Hapus produk "${product.name}"?',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              try {
                await Provider.of<ProductProvider>(context, listen: false)
                    .deleteProduct(product.id!);
                _showSuccessSnackbar('Produk berhasil dihapus');
                if (mounted) {
                  Navigator.pop(context);
                }
              } catch (e) {
                _showErrorSnackbar('Gagal menghapus produk: $e');
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  void _showSuccessSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}