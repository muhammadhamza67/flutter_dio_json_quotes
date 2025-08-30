import 'package:flutter/material.dart';
import 'services/api_service.dart';
import 'models/qourt.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: QuotesPage(),
    );
  }
}

class QuotesPage extends StatefulWidget {
  @override
  State<QuotesPage> createState() => _QuotesPageState();
}

class _QuotesPageState extends State<QuotesPage> {
  final api = ApiService();
  late Future<List<Qourt>> quotes;

  @override
  void initState() {
    super.initState();
    quotes = api.fetchQuotes(); // use updated API
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Quotes")),
      body: FutureBuilder<List<Qourt>>(
        future: quotes,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          final data = snapshot.data ?? [];
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, i) {
              return ListTile(
                title: Text(
                  data[i].quote, // show quote text
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("- ${data[i].author}"), // show author
              );
            },
          );
        },
      ),
    );
  }
}
