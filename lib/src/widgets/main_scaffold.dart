
import 'package:ferrotodo_flutter/src/screens/cart_screen.dart';
import 'package:ferrotodo_flutter/src/screens/categories_screen.dart';
import 'package:ferrotodo_flutter/src/screens/company_screen.dart';
import 'package:ferrotodo_flutter/src/screens/home_screen.dart';
import 'package:ferrotodo_flutter/src/screens/news_screen.dart';
import 'package:ferrotodo_flutter/src/screens/offers_screen.dart';
import 'package:ferrotodo_flutter/src/screens/profile_screen.dart';
import 'package:ferrotodo_flutter/src/screens/settings_screen.dart';
import 'package:ferrotodo_flutter/src/screens/search_screen.dart';
import 'package:ferrotodo_flutter/src/screens/chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ferrotodo_flutter/src/providers/cart_provider.dart';

/// A StatefulWidget that provides the main scaffold structure for the application.
///
/// This includes an AppBar, a Drawer (side menu), a BottomNavigationBar,
/// and a body that changes based on the selected tab in the BottomNavigationBar.
class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  _MainScaffoldState createState() => _MainScaffoldState();
}

/// The State class for MainScaffold.
///
/// Manages the selected index for the BottomNavigationBar and the corresponding
/// screen displayed in the body.
class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  /// A list of widgets (screens) to be displayed in the body of the Scaffold.
  /// The index of this list corresponds to the selected index of the BottomNavigationBar.
  static final List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    CategoriesScreen(),
    ProfileScreen(),
    SettingsScreen(),
  ];

  /// Handles the tap event on a BottomNavigationBar item.
  ///
  /// Updates the [_selectedIndex] and triggers a rebuild to display the
  /// corresponding screen.
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// The application's top bar.
      /// It has a yellow background, a title, and action icons for search and cart.
      appBar: AppBar(
        backgroundColor: Colors.yellow, // Fondo amarillo para todo el AppBar
        title: Text(
          'Ferrotodo',
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        actions: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Search icon button.
              /// Navigates to the SearchScreen when pressed.
              IconButton(
                iconSize: 18.0, // Reducir el tamaño del icono
                icon: Icon(Icons.search),
                padding: EdgeInsets.zero, // Eliminar padding
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SearchScreen()),
                  );
                },
              ),
              /// Shopping cart icon with item count badge.
              /// Uses Consumer to listen to CartProvider changes and update the badge.
              /// Navigates to the CartScreen when pressed.
              Consumer<CartProvider>(
                builder: (_, cart, ch) => Stack(
                  children: [
                    IconButton(
                      iconSize: 18.0, // Reducir el tamaño del icono
                      icon: Icon(Icons.shopping_cart),
                      padding: EdgeInsets.zero, // Eliminar padding
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => CartScreen()),
                        );
                      },
                    ),
                    /// Badge displaying the number of items in the cart.
                    Positioned(
                      right: 0,
                      top: 0,
                      child: CircleAvatar(
                        radius: 8,
                        backgroundColor: Colors.red,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            cart.itemCount.toString(),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      /// The side navigation drawer (hamburger menu).
      /// Contains a list of navigation options.
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            /// Drawer header with app title.
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.amber,
              ),
              child: Text('Menú', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            /// Navigation list tiles for various screens.
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Inicio'),
              onTap: () {
                Navigator.pop(context);
                _onItemTapped(0); // Navegar a la pantalla de inicio
              },
            ),
            ListTile(
              leading: Icon(Icons.business),
              title: Text('Empresa'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CompanyScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.article),
              title: Text('Noticias'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => NewsScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.category),
              title: Text('Categorías'),
              onTap: () {
                Navigator.pop(context);
                _onItemTapped(1); // Navegar a la nueva pantalla de categorías
              },
            ),
            ListTile(
              leading: Icon(Icons.local_offer),
              title: Text('Ofertas'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => OffersScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.chat),
              title: Text('Chat con Asistente'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChatScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.shopping_cart),
              title: Text('Carrito'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CartScreen()),
                );
              },
            ),
          ],
        ),
      ),
      /// The main content area of the Scaffold.
      /// Displays the widget corresponding to the currently selected tab.
      body: _widgetOptions.elementAt(_selectedIndex),
      /// The bottom navigation bar for primary navigation.
      /// Has a yellow background and displays different icons and labels.
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.yellow, // Fondo amarillo
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categorías',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Ajustes',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.amber[800],
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}
