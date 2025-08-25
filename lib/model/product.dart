class Product {
  late int id ,stock;
  late String title , description ,category,thumbnail ,brand ;
  late double price ,discountPercentage , rating ;
  late List<String> tags ;

  // Product({required this.id ,required this.title,required this.description,required this.category
  // ,required this.price ,required this.rating,required this.discountPercentage ,required this.stock
  // ,required this.tags ,required this.brand ,required this.thumbnail});
  Product({required this.id ,required this.title,required this.price,required this.category ,
  required this.thumbnail,required this.rating ,required this.description });

   

}