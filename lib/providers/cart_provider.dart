import 'package:flutter/cupertino.dart';
import 'package:shoppify/models/cart_model.dart';
import 'package:shoppify/services/cart_service.dart';

class CartProvider extends ChangeNotifier {
  CartModel? cartModel;
  String? message;

  Future<void> getCartById({String? userId}) async {
    cartModel;
    notifyListeners();
  }

  Future<void> addProductToCart({String? userId, required int productId}) async {
    message = await CartService.addProductToCart(userId: userId, productId: productId);
    await getCartById(userId: userId);
    notifyListeners();
  }
  Future<void> removeProductFromCart({required int userId, required int productId}) async {
    message = await CartService.removeProductFromCart(productId: productId);
    await getCartById();
    notifyListeners();
  }
}