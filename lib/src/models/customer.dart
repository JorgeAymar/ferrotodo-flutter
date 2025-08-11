
/// Represents a customer in the Ferrotodo application.
class Customer {
  /// The name of the customer.
  final String name;

  /// The email address of the customer.
  final String email;

  /// The address of the customer.
  final String address;

  /// The phone number of the customer.
  final String phone;

  /// Creates a [Customer] instance.
  Customer({
    required this.name,
    required this.email,
    required this.address,
    required this.phone,
  });
}
