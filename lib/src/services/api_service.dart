
import 'package:ferrotodo_flutter/src/models/category.dart';
import 'package:ferrotodo_flutter/src/models/product.dart';

import 'package:ferrotodo_flutter/src/models/news.dart';

import 'package:ferrotodo_flutter/src/models/customer.dart';

/// A service class that simulates API calls to fetch various data for the Ferrotodo application.
///
/// This class provides static methods to retrieve customer data, most sold products,
/// news articles, products on offer, and product categories.
class ApiService {
  /// Retrieves simulated customer data.
  ///
  /// Returns a [Customer] object with predefined details.
  static Customer getCustomerData() {
    return Customer(
      name: 'Juan Perez',
      email: 'juan.perez@ferrotodo.com',
      address: 'Av. Principal 123, Ciudad',
      phone: '+51 987 654 321',
    );
  }

  /// Retrieves a list of simulated most sold products.
  ///
  /// Returns a [List<Product>] containing various product entries.
  static List<Product> getMostSoldProducts() {
    return [
      Product(name: 'Taladro Rotomartillo 1/2', price: '\$1700', oldPrice: '\$1800', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Disco de Corte 4 1/2', price: '\$45', oldPrice: '\$50', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Guantes de Carnaza Cortos', price: '\$70', oldPrice: '\$80', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Varilla Corrugada 3/8', price: '\$170', oldPrice: '\$180', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Electrodo 6013 1/8', price: '\$110', oldPrice: '\$120', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Compresor de Aire 25 Lts', price: '\$2800', oldPrice: '\$3000', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Lentes de Seguridad Claros', price: '\$45', oldPrice: '\$50', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Sierra Caladora', price: '\$900', oldPrice: '\$1000', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Careta para Soldar Electrónica', price: '\$380', oldPrice: '\$400', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Casco de Seguridad Amarillo', price: '\$140', oldPrice: '\$150', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Taladro Rotomartillo 1/2', price: '\$1700', oldPrice: '\$1800', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Disco de Corte 4 1/2', price: '\$45', oldPrice: '\$50', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Guantes de Carnaza Cortos', price: '\$70', oldPrice: '\$80', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Varilla Corrugada 3/8', price: '\$170', oldPrice: '\$180', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Electrodo 6013 1/8', price: '\$110', oldPrice: '\$120', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Compresor de Aire 25 Lts', price: '\$2800', oldPrice: '\$3000', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Lentes de Seguridad Claros', price: '\$45', oldPrice: '\$50', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Sierra Caladora', price: '\$900', oldPrice: '\$1000', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Careta para Soldar Electrónica', price: '\$380', oldPrice: '\$400', imageUrl: 'https://picsum.photos/150', isOffer: true),
      Product(name: 'Casco de Seguridad Amarillo', price: '\$140', oldPrice: '\$150', imageUrl: 'https://picsum.photos/150', isOffer: true),
    ];
  }

  /// Retrieves a list of simulated news articles.
  ///
  /// Returns a [List<News>] containing various news entries.
  static List<News> getNews() {
    return [
      News(
        title: '¡Gran Apertura de Sucursal!',
        description: 'Te invitamos a la inauguración de nuestra nueva sucursal en el centro de la ciudad. ¡Grandes descuentos y sorpresas!',
        imageUrl: 'https://picsum.photos/150',
        date: DateTime(2025, 7, 30),
      ),
      News(
        title: 'Nuevos Productos en Herramientas',
        description: 'Descubre nuestra nueva línea de herramientas eléctricas de última generación. ¡Potencia y precisión para tus proyectos!',
        imageUrl: 'https://picsum.photos/150',
        date: DateTime(2025, 7, 25),
      ),
      News(
        title: 'Consejos para Soldadura Segura',
        description: 'Aprende las mejores prácticas para soldar de forma segura con nuestra guía completa. ¡Protege tu salud y tus proyectos!',
        imageUrl: 'https://picsum.photos/150',
        date: DateTime(2025, 7, 20),
      ),
      News(
        title: 'Innovación en Materiales de Construcción',
        description: 'Explora nuestros nuevos materiales de construcción sostenibles y de alta resistencia. ¡Construye el futuro con nosotros!',
        imageUrl: 'https://picsum.photos/150',
        date: DateTime(2025, 7, 15),
      ),
      News(
        title: 'Ofertas Exclusivas para Clientes Registrados',
        description: 'Regístrate hoy y accede a descuentos especiales en una amplia gama de productos. ¡No te lo pierdas!',
        imageUrl: 'https://picsum.photos/150',
        date: DateTime(2025, 7, 10),
      ),
      News(
        title: 'Guía Completa de Herramientas Manuales',
        description: 'Descubre las herramientas manuales esenciales para cada trabajo y cómo elegir las mejores para tus necesidades.',
        imageUrl: 'https://picsum.photos/150',
        date: DateTime(2025, 7, 5),
      ),
      News(
        title: 'Seguridad en el Trabajo: Equipos de Protección Personal',
        description: 'Conoce la importancia de los EPP y nuestra selección de equipos de seguridad para protegerte en cada tarea.',
        imageUrl: 'https://picsum.photos/150',
        date: DateTime(2025, 7, 1),
      ),
      News(
        title: 'Tendencias en Diseño de Interiores con Materiales Ferreteros',
        description: 'Inspírate con ideas creativas para incorporar elementos de ferretería en la decoración de tu hogar u oficina.',
        imageUrl: 'https://picsum.photos/150',
        date: DateTime(2025, 6, 28),
      ),
      News(
        title: 'Mantenimiento de Herramientas Eléctricas: Consejos Clave',
        description: 'Aprende a prolongar la vida útil de tus herramientas eléctricas con nuestros consejos de mantenimiento y cuidado.',
        imageUrl: 'https://picsum.photos/150',
        date: DateTime(2025, 6, 20),
      ),
      News(
        title: 'Proyectos DIY con Ferrotodo: Construye tu Propio Estante',
        description: 'Sigue nuestra guía paso a paso para construir un estante resistente y funcional con materiales de Ferrotodo.',
        imageUrl: 'https://picsum.photos/150',
        date: DateTime(2025, 6, 15),
      ),
    ];
  }

  /// Retrieves a list of simulated products that are currently on offer.
  ///
  /// Filters products from all categories to find those marked as [isOffer].
  static List<Product> getOfferProducts() {
    List<Product> allProducts = [];
    for (var category in getCategories()) {
      allProducts.addAll(category.products);
    }
    return allProducts.where((product) => product.isOffer).toList();
  }

  /// Retrieves a list of simulated product categories.
  ///
  /// Returns a [List<Category>] containing various categories with their associated products.
  static List<Category> getCategories() {
    return [
      Category(
        name: 'ABRASIVOS',
        products: [
          Product(name: 'Disco de Corte 4 1/2', price: '\$45', oldPrice: '\$50', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Lija de Agua Grano 100', price: '\$8', oldPrice: '\$10', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Carda de Copa 3', price: '\$100', oldPrice: '\$120', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Disco de Desbaste 7', price: '\$80', oldPrice: '\$90', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Fibra Abrasiva', price: '\$25', oldPrice: '\$30', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Rueda Abrasiva', price: '\$150', oldPrice: '\$170', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Cepillo de Alambre', price: '\$60', oldPrice: '\$70', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Punta Montada', price: '\$40', oldPrice: '\$45', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Lija para Madera', price: '\$12', oldPrice: '\$15', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Borla para Pulir', price: '\$90', oldPrice: '\$100', imageUrl: 'https://picsum.photos/150', isOffer: true),
        ],
      ),
      Category(
        name: 'ACEROS',
        products: [
          Product(name: 'Varilla Corrugada 3/8', price: '\$170', oldPrice: '\$180', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Perfil Tubular 2x1', price: '\$330', oldPrice: '\$350', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Lámina Negra Cal. 18', price: '\$480', oldPrice: '\$500', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Ángulo de Acero', price: '\$200', oldPrice: '\$220', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Solera de Acero', price: '\$150', oldPrice: '\$160', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Viga IPR', price: '\$1200', oldPrice: '\$1300', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Canal Monten', price: '\$400', oldPrice: '\$420', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Tubo Cédula 40', price: '\$600', oldPrice: '\$650', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Placa de Acero', price: '\$800', oldPrice: '\$850', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Alambre Recocido', price: '\$50', oldPrice: '\$60', imageUrl: 'https://picsum.photos/150', isOffer: true),
        ],
      ),
      Category(
        name: 'EPP (Equipos de Protección Personal)',
        products: [
          Product(name: 'Guantes de Carnaza Cortos', price: '\$70', oldPrice: '\$80', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Lentes de Seguridad Claros', price: '\$45', oldPrice: '\$50', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Casco de Seguridad Amarillo', price: '\$140', oldPrice: '\$150', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Mascarilla para Polvo con Válvula', price: '\$25', oldPrice: '\$30', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Tapones Auditivos', price: '\$15', oldPrice: '\$20', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Faja Sacrolumbar', price: '\$200', oldPrice: '\$220', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Botas de Seguridad', price: '\$800', oldPrice: '\$900', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Chaleco Brigadista', price: '\$120', oldPrice: '\$130', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Arnés de Seguridad', price: '\$1500', oldPrice: '\$1600', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Impermeable', price: '\$300', oldPrice: '\$350', imageUrl: 'https://picsum.photos/150', isOffer: true),
        ],
      ),
      Category(
        name: 'MÁQUINAS Y HERRAMIENTAS',
        products: [
          Product(name: 'Taladro Rotomartillo 1/2', price: '\$1700', oldPrice: '\$1800', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Cortadora de Metales 14', price: '\$2400', oldPrice: '\$2500', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Compresor de Aire 25 Lts', price: '\$2800', oldPrice: '\$3000', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Esmeriladora Angular 4 1/2', price: '\$1100', oldPrice: '\$1200', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Pistola de Calor', price: '\$600', oldPrice: '\$650', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Sierra Caladora', price: '\$900', oldPrice: '\$1000', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Juego de Llaves Combinadas', price: '\$800', oldPrice: '\$900', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Gato Hidráulico 2 Ton', price: '\$1200', oldPrice: '\$1300', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Multímetro Digital', price: '\$400', oldPrice: '\$450', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Caja de Herramientas', price: '\$700', oldPrice: '\$800', imageUrl: 'https://picsum.photos/150', isOffer: true),
        ],
      ),
      Category(
        name: 'SOLDADURA',
        products: [
          Product(name: 'Electrodo 6013 1/8', price: '\$110', oldPrice: '\$120', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Careta para Soldar Electrónica', price: '\$380', oldPrice: '\$400', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Planta para Soldar Inverter', price: '\$4300', oldPrice: '\$4500', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Microalambre', price: '\$500', oldPrice: '\$550', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Antorcha para Soldar', price: '\$1200', oldPrice: '\$1300', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Pinza de Tierra', price: '\$150', oldPrice: '\$160', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Cepillo para Soldador', price: '\$80', oldPrice: '\$90', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Gel Antichispa', price: '\$100', oldPrice: '\$110', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Cortador de Plasma', price: '\$8000', oldPrice: '\$8500', imageUrl: 'https://picsum.photos/150', isOffer: true),
          Product(name: 'Máquina de Soldar TIG', price: '\$6000', oldPrice: '\$6500', imageUrl: 'https://picsum.photos/150', isOffer: true),
        ],
      ),
    ];
  }
}
