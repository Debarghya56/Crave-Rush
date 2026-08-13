
import '../models/cart_item.dart';
import '../models/product.dart';
import 'package:flutter/foundation.dart';

class CartProvider extends ChangeNotifier{
    final Map <String, CartItem> _items= {};

    Map <String, CartItem> get items => _items;
    List <CartItem> get itemList => _items.values.toList();

    int get itemCount => _items.values.fold(0, (sum, item) => sum + item.quantity);

    double get totalPrice =>
        _items.values.fold(0.0, (sum, item) => sum + item.totalPrice);
    
    bool isInCart(String productId) => _items.containsKey(productId);

    void addToCart (Product product) {
        if (_items.containsKey(product.id)){
            _items[product.id]!.quantity +=1;
        } else {
            _items[product.id]= CartItem(product: product);
        }
        notifyListeners();
    }

    void incrementQuantity (String productId){
        if (items.containsKey(productId)){
            _items[productId]!.quantity +=1;
        }notifyListeners();
    }

    void decrementQuantity (String productId){
        if (!items.containsKey(productId)) return;
        if ((items[productId]!.quantity) > 1){
            _items[productId]!.quantity -=1;
        }
        else{
            _items.remove(productId);
        }
        notifyListeners();
    }

    void clearCart(){
        _items.clear();
        notifyListeners();
    }

    void removeItem(String productId){
        _items.remove(productId);
        notifyListeners();
    }
}
