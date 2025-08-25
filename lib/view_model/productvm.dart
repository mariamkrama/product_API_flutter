import 'package:dio/dio.dart';
import '../model/product.dart';
class ProductVM {
  List<Product> products = [];
Future<List<Product>> getProducts() async {
  Dio dio = Dio();

      Response response = await dio.get('https://dummyjson.com/products');
      List mydata = response.data['products'];
      mydata.forEach((element) {
        Product product = Product(
          id: element['id'],
          title: element['title'],
          description: element['description'],
          price: element['price'],
          // discountPercentage: element['discountPercentage'],
          rating: element['rating'],
          // stock: element['stock'],
          // brand: element['brand'],
          category: element['category'],

          thumbnail: element['thumbnail'],
          // tags: List<String>.from(element['tags']),
        );
        products.add(product);
      });
    
    return products;
  }
 
}