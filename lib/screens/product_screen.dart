import 'package:flutter/material.dart';
import 'package:product_api/view_model/productvm.dart';
import 'package:provider/provider.dart';
import '../model/product.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key, required this.category});
  final String category;

  @override
  _ProductScreenState createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  late Future<List<Product>> _productsFuture;
  ProductVM productVM = ProductVM();

  @override
  void initState() {
    super.initState();
    _productsFuture = productVM.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
       backgroundColor: Color.fromARGB(255, 189, 39, 114),

        title: Text(
          widget.category.toUpperCase(),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            icon: Badge(
              label: Consumer<CartProvider>(
                builder: (context, cart, child) => Text(
                  cart.cartItems.length.toString(),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              child: const Icon(Icons.shopping_cart_outlined , color: Colors.white,),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CartScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Product>>(
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(
                    'Failed to load products',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('No products available in this category'),
            );
          } else {
            final categoryProducts = snapshot.data!
                .where((product) => product.category == widget.category)
                .toList();

            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: categoryProducts.length,
                itemBuilder: (context, index) {
                  final product = categoryProducts[index];
                  return ProductCard(
                    product: product,
                    onTap: () => _navigateToProductDetails(context, product),
                  );
                },
              ),
            );
          }
        },
      ),
    );
  }

  void _navigateToProductDetails(BuildContext context, Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailsScreen(product: product),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                color: Colors.grey[100],
                child: Stack(
                  children: [
                    Center(
                      child: Image.network(
                        product.thumbnail ?? 'https://via.placeholder.com/150',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.broken_image,
                              size: 40, color: Colors.grey);
                        },
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Color.fromARGB(255, 189, 39, 114).withOpacity(0.7),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Text(
                          '\$${product.price?.toStringAsFixed(2) ?? '0.00'}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    
                    children: [

                      Icon(Icons.star, size: 18, color:Color.fromARGB(255, 189, 39, 114)),
                      const SizedBox(width: 4),
                      Text(
                        product.rating?.toStringAsFixed(1) ?? '0.0',
                        style: const TextStyle(fontSize: 14 ),
                      ),
                      const Spacer(),
                      const Text(
                        'View Details',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color.fromARGB(255, 189, 39, 114),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductDetailsScreen extends StatelessWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          product.title,
          style: const TextStyle(fontWeight: FontWeight.bold , color: Colors.white),
        ),
        elevation: 0,
        backgroundColor: Color.fromARGB(255, 189, 39, 114),
         actions: [
          IconButton(
            icon: Badge(
              label: Consumer<CartProvider>(
                builder: (context, cart, child) => Text(
                  cart.cartItems.length.toString(),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              child: const Icon(Icons.shopping_cart_outlined , color: Colors.white,),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CartScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 300,
                  color: Colors.grey[100],
                  child: Center(
                    child: Image.network(
                      product.thumbnail ?? 'https://via.placeholder.com/300',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.title,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color:const  Color.fromARGB(255, 189, 39, 114),
                            ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                         const  Icon(Icons.star, size: 20, color: Color.fromARGB(255, 189, 39, 114)),
                          const SizedBox(width: 4),
                          Text(
                            product.rating?.toStringAsFixed(1) ?? '0.0',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const Spacer(),
                          Text(
                            '\$${product.price?.toStringAsFixed(2) ?? '0.00'}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 189, 39, 114),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Divider( ),
                      const SizedBox(height: 16),
                      const Text(
                        'Description',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        product.description ?? 'No description available',
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 100), // Space for FAB
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 20,
            right: 20,
            child: FloatingActionButton(
              onPressed: () {
                cartProvider.addToCart(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${product.title} added to cart'),
                    duration: const Duration(seconds: 2),
                    backgroundColor:Color.fromARGB(255, 189, 39, 114),
                  ),
                );
              },
              child: const Icon(Icons.add_shopping_cart , color: Colors.white,),
              backgroundColor: Color.fromARGB(255, 189, 39, 114),
            ),
          ),
        ],
      ),
    );
  }
}