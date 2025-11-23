class Productsmodel {
  final List<dynamic> Products;
  Productsmodel({required this.Products});
  factory Productsmodel.fromJson(List<dynamic> json) {
    return Productsmodel(Products: json);
  }
}
