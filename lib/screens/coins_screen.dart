import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../utils/background_container.dart';

class CoinsScreen extends StatefulWidget {
  const CoinsScreen({super.key});

  @override
  State<CoinsScreen> createState() => _CoinsScreenState();
}

class _CoinsScreenState extends State<CoinsScreen> {
  Map<String, dynamic> _quotes = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _fetchCoins();
  }

  _fetchCoins() async {
    final url = Uri.parse("https://economia.awesomeapi.com.br/json/last/USD-BRL,EUR-BRL,BTC-BRL,GBP-BRL");
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        setState(() {
          _quotes = json.decode(response.body);
          _loading = false;
        });
      }
    } catch (e) {
      // Tratar erro
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cotação de Moedas'), backgroundColor: const Color(0xFF0d3a4c)),
      body: BackgroundContainer(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: _quotes.length,
                itemBuilder: (context, index) {
                  String key = _quotes.keys.elementAt(index);
                  var coin = _quotes[key];
                  return ListTile(
                    title: Text(coin['name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    subtitle: Text("Compra: R\$ ${coin['bid']}", style: const TextStyle(color: Colors.white70)),
                  );
                },
              ),
      ),
    );
  }
}