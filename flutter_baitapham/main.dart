void main() {
  List<Map<String, dynamic>> cart = [];

  // Thêm sản phẩm
  void addProduct(String name, int quantity, double price) {
    cart.add({'name': name, 'quantity': quantity, 'price': price});
  }

  // Sửa sản phẩm
  void editProduct(int index, {String? name, int? quantity, double? price}) {
    if (index >= 0 && index < cart.length) {
      if (name != null) cart[index]['name'] = name;
      if (quantity != null) cart[index]['quantity'] = quantity;
      if (price != null) cart[index]['price'] = price;
    }
  }

  // Xóa sản phẩm
  void removeProduct(int index) {
    if (index >= 0 && index < cart.length) {
      cart.removeAt(index);
    }
  }

  // Hiển thị giỏ hàng
  void showCart() {
    print("Giỏ hàng:");
    for (var product in cart) {
      print(
        "${product['name']} - SL: ${product['quantity']} - Giá: ${product['price']}",
      );
    }
  }

  // Tính tổng tiền
  double totalAmount() {
    double total = 0;
    for (var product in cart) {
      total += product['quantity'] * product['price'];
    }
    return total;
  }

  // Demo
  addProduct("Sách", 2, 50.0);
  addProduct("Bút", 5, 10.0);
  showCart();

  editProduct(1, quantity: 10);
  showCart();

  print("Tổng tiền: ${totalAmount()}");

  removeProduct(0);
  showCart();
}
