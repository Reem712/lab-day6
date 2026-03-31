import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/product_list_widget.dart';
import 'sign_in_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> categories = ["All Products"];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  void loadCategories() async {
    try {
      final fetched = await ApiService.getCategories();
      setState(() {
        categories.addAll(fetched);
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      // Optional: show error message
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: Color(0xffc10a81)),
        ),
      );
    }

    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
          appBar: AppBar(
            title: const Text(
              "Products",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            backgroundColor: const Color(0xffc10a81),
            centerTitle: true,
            bottom: TabBar(
              isScrollable: true,
              indicatorColor: Colors.white,
              tabs: categories.map((c) => Tab(text: c.toUpperCase())).toList(),
            ),
          ),
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const DrawerHeader(
                  decoration: BoxDecoration(color: Color(0xffc10a81)),
                  child: Text(
                    "Menu",
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ),
                ListTile(title: const Text("Profile"), onTap: () {}),
                ListTile(title: const Text("Settings"), onTap: () {}),
                ListTile(
                  title: const Text("Logout"),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
          body: TabBarView(
            children: categories.map((cat) {
              final apiUrl = cat == "All Products"
                  ? 'https://dummyjson.com/products'
                  : 'https://dummyjson.com/products/category/${cat.toLowerCase()}';
              return ProductListWidget(apiUrl: apiUrl);
            }).toList(),
          )),
    );
  }
}
