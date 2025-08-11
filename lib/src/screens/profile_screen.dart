
import 'package:ferrotodo_flutter/src/models/customer.dart';
import 'package:ferrotodo_flutter/src/services/api_service.dart';
import 'package:flutter/material.dart';

/// A StatelessWidget that displays the customer's profile information.
///
/// Fetches customer data from [ApiService] and presents it in a readable format.
class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  /// The customer data to be displayed, fetched from [ApiService].
  final Customer customer = ApiService.getCustomerData();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Perfil del Cliente'),
      ),
      /// Body of the screen, displaying customer details.
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Displays the customer's name.
            Text(
              'Nombre: ${customer.name}',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            /// Displays the customer's email.
            Text(
              'Email: ${customer.email}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            /// Displays the customer's address.
            Text(
              'Dirección: ${customer.address}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            /// Displays the customer's phone number.
            Text(
              'Teléfono: ${customer.phone}',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
