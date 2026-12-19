import "package:flutter/services.dart";
import "package:nham_nham/data/datasources/local/storage/order_storage.dart";
import "package:nham_nham/models/order.dart";
import 'package:logger/logger.dart';
import "dart:convert";

var logger = Logger();

class OrderLocalDatasources {
  List<Order> orderData = [];
  final String assetPath = "lib/data/datasources/mocks/order.mock.json";
  final OrderStorage _storage = const OrderStorage('order.mock.json');

  List<Order> _decode(String data) {
    final List jsonList = json.decode(data)['orders'];
    return jsonList.map((json) => Order.fromJson(json)).toList();
  }

  Future<void> loadOrder() async {
    try {
      final saved = await _storage.read();
      if (saved != null) {
        orderData = _decode(saved);
        logger.i("Loaded ${orderData.length} orders from local storage");
        return;
      }
    } catch (error) {
      logger.w("Could not read saved orders, using the bundled ones: $error");
    }

    try {
      orderData = _decode(await rootBundle.loadString(assetPath));
      logger.i("Loaded ${orderData.length} orders from assets");
    } catch (error) {
      logger.e("Failed to load orders: $error");
      orderData = [];
    }
  }

  Future<void> saveOrders() async {
    try {
      final jsonMap = {
        'orders': orderData.map((order) => order.toJson()).toList(),
      };
      await _storage.write(JsonEncoder.withIndent('  ').convert(jsonMap));
      logger.i("${orderData.length} orders saved");
    } catch (error) {
      logger.e("Failed to save orders: $error");
      throw Exception('Failed to save orders');
    }
  }

  Future<void> addOrder(Order order) async {
    orderData.add(order);
    await saveOrders();
    logger.i("Order ${order.id} added successfully");
  }
}
