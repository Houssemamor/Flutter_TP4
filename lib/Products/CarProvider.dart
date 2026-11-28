import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../Classes/Car.dart';

class CarProvider with ChangeNotifier {
  List<Car> _cars = [];
  bool _isLoading = false;

  List<Car> get cars => _cars;
  bool get isLoading => _isLoading;

  Future<void> fetchCars() async {
    _isLoading = true;
    notifyListeners();

    // ponytail: offline demo data when no key is supplied; use the real API
    // with --dart-define=AUTO_DEV_API_KEY=<key>. Upgrade path: server proxy.
    const apiKey = String.fromEnvironment('AUTO_DEV_API_KEY');
    if (apiKey.isEmpty) {
      _cars = _sampleCars();
    } else {
      try {
        final response = await http
            .get(Uri.parse('https://auto.dev/api/listings?apikey=$apiKey'));
        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          _cars = (data['records'] as List)
              .map((car) => Car.fromJson(car))
              .toList();
        } else {
          _cars = _sampleCars();
        }
      } catch (_) {
        _cars = _sampleCars();
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  List<Car> _sampleCars() {
    return [
      Car(
          id: 1,
          vin: 'DEMO001',
          year: 2022,
          make: 'Toyota',
          model: 'Corolla',
          price: '21000',
          mileage: '15000',
          city: 'Tunis',
          photoUrls: const []),
      Car(
          id: 2,
          vin: 'DEMO002',
          year: 2023,
          make: 'Renault',
          model: 'Clio',
          price: '18500',
          mileage: '9000',
          city: 'Sfax',
          photoUrls: const []),
      Car(
          id: 3,
          vin: 'DEMO003',
          year: 2021,
          make: 'Peugeot',
          model: '208',
          price: '17000',
          mileage: '22000',
          city: 'Sousse',
          photoUrls: const []),
    ];
  }

  // Payment is simulated for the lab: no PayPal token or secret is stored.
  // The UI only needs an approval URL to demonstrate the purchase flow.
  Future<String> createPayPalPayment(double totalPrice) async {
    return Uri.https('example.com', '/paypal/approval', <String, String>{
      'amount': totalPrice.toStringAsFixed(2),
      'currency': 'USD',
    }).toString();
  }
}
