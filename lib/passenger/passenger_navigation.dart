import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:myapp/passenger/passenger_favorites_screen.dart';
import 'package:myapp/passenger/passenger_itinerary_screen.dart';
import 'package:myapp/passenger/passenger_lines_screen.dart';
import 'package:myapp/passenger/passenger_map_screen.dart';

class PassengerNavigation extends StatefulWidget {
  const PassengerNavigation({super.key});

  @override
  State<PassengerNavigation> createState() => _PassengerNavigationState();
}

class _PassengerNavigationState extends State<PassengerNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const PassengerMapScreen(),
    const PassengerLinesScreen(),
    const PassengerItineraryScreen(),
    const PassengerFavoritesScreen(),
  ];

  final List<String> _titles = [
    'Passager - Carte OSM',
    'Lignes de Bus',
    'Trouver un Itinéraire',
    'Favoris',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<Widget> _buildActions(int index) {
    if (index == 1 || index == 3) { // Lignes & Favoris
      return [
        IconButton(
          icon: const Icon(Icons.maps_ugc_outlined), // Placeholder icon
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.star_outline), // Placeholder icon
          onPressed: () {},
        ),
      ];
    } else if (index == 1) { // Lignes
        IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: BusLineSearchDelegate(),
              );
            },
          );
    }
    return [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        actions: _buildActions(_selectedIndex),
        automaticallyImplyLeading: false, // Removes back arrow
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.map),
            label: 'Carte',
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.bus),
            label: 'Lignes',
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.route),
            label: 'Itinéraire',
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.heart),
            label: 'Favoris',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed, // Ensures labels are always visible
      ),
    );
  }
}
