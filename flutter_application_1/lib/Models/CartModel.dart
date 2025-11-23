class Cartmodel {
  final double totalPrice;
  final List<dynamic> producst;

  Cartmodel({required this.totalPrice, required this.producst});

  factory Cartmodel.fromJson(Map<String, dynamic> json) {
    return Cartmodel(totalPrice: json["totalPrice"], producst: json["products"]);
  }
}
