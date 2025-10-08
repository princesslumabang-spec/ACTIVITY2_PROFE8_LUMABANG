import '../models/order.dart';

class OrderService {
  Order currentOrder = Order(product: "Water Jug", quantity: 0, price: 50.0);

  void addItem() {
    currentOrder.quantity++;
  }

  void removeItem() {
    if (currentOrder.quantity > 0) {
      currentOrder.quantity--;
    }
  }
}
