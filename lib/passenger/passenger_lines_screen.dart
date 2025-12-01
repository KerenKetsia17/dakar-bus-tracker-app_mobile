import 'package:flutter/material.dart';

class PassengerLinesScreen extends StatelessWidget {
  const PassengerLinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Écran des lignes - À implémenter'),
    );
  }
}

class BusLineSearchDelegate extends SearchDelegate {
  @override
  String get searchFieldLabel => 'Nom de la ligne';

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return const Center(
      child: Text('Résultats de la recherche'),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return const Center(
      child: Text(''),
    );
  }
}
