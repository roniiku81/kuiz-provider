// Flutter full project in one file (main.dart)
// UI improved + cart full + login + calculator
// Note: This is a single-file demo structure for learning.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

// -------------------- PROVIDERS ----------------------
class UserProvider with ChangeNotifier {
  String? username;

  void login(String name) {
    username = name;
    notifyListeners();
  }

  void logout() {
    username = null;
    notifyListeners();
  }
}

class CartItem {
  String name;
  int qty;
  double price;

  CartItem({required this.name, this.qty = 1, required this.price});
}

class CartProvider with ChangeNotifier {
  final List<CartItem> cart = [];

  void addItem(String name, double price) {
    final index = cart.indexWhere((e) => e.name == name);

    if (index == -1) {
      cart.add(CartItem(name: name, price: price));
    } else {
      cart[index].qty++;
    }
    notifyListeners();
  }

  void removeItem(String name) {
    final index = cart.indexWhere((e) => e.name == name);
    if (index != -1) {
      if (cart[index].qty > 1) {
        cart[index].qty--;
      } else {
        cart.removeAt(index);
      }
    }
    notifyListeners();
  }

  int get totalItems => cart.fold(0, (sum, item) => sum + item.qty);

  double get totalPrice => cart.fold(0, (sum, item) => sum + (item.price * item.qty));

  void clear() {
    cart.clear();
    notifyListeners();
  }
}

// ----------------------- LOGIN PAGE ----------------------
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameC = TextEditingController();

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Login", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              TextField(
                controller: nameC,
                decoration: const InputDecoration(labelText: "Nama", border: OutlineInputBorder()),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Provider.of<UserProvider>(context, listen: false).login(nameC.text);
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage()));
                },
                child: const Text("Login"),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------------ HOME PAGE ----------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Halo, ${user.username}!"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Provider.of<UserProvider>(context, listen: false).logout();
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()));
            },
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            menuButton(context, "Kalkulator", const KalkulatorPage()),
            menuButton(context, "Belanja", const ProductListPage()),
          ],
        ),
      ),
    );
  }

  Widget menuButton(BuildContext context, String title, Widget page) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 55)),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
        child: Text(title, style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}

// ------------------------ KALKULATOR ----------------------
class KalkulatorPage extends StatefulWidget {
  const KalkulatorPage({super.key});

  @override
  State<KalkulatorPage> createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  final c1 = TextEditingController();
  final c2 = TextEditingController();
  double hasil = 0;

  void hitung(String tipe) {
    double a = double.tryParse(c1.text) ?? 0;
    double b = double.tryParse(c2.text) ?? 0;

    setState(() {
      if (tipe == "+") hasil = a + b;
      if (tipe == "-") hasil = a - b;
      if (tipe == "x") hasil = a * b;
      if (tipe == "/") hasil = b == 0 ? 0 : a / b;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kalkulator")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: c1, decoration: const InputDecoration(labelText: "Angka 1", border: OutlineInputBorder())),
            const SizedBox(height: 12),
            TextField(controller: c2, decoration: const InputDecoration(labelText: "Angka 2", border: OutlineInputBorder())),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                calcBtn("+"), calcBtn("-"), calcBtn("x"), calcBtn("/"),
              ],
            ),
            const SizedBox(height: 20),
            Text("Hasil: $hasil", style: const TextStyle(fontSize: 24))
          ],
        ),
      ),
    );
  }

  Widget calcBtn(String op) {
    return ElevatedButton(
      onPressed: () => hitung(op),
      child: Text(op),
    );
  }
}

// ------------------------ PRODUCT LIST ----------------------
class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  final List<Map<String, dynamic>> barang = const [
    {"name": "Apel", "price": 5000},
    {"name": "Jeruk", "price": 7000},
    {"name": "Pisang", "price": 4000},
    {"name": "Mangga", "price": 10000},
  ];

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Barang"),
        actions: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartPage())),
              ),
              if (cart.totalItems > 0)
                CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.red,
                  child: Text("${cart.totalItems}", style: const TextStyle(fontSize: 12, color: Colors.white)),
                ),
            ],
          ),
          const SizedBox(width: 10)
        ],
      ),

      body: ListView.builder(
        itemCount: barang.length,
        itemBuilder: (context, index) {
          final item = barang[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(item["name"]),
              subtitle: Text("Rp ${item["price"]}"),
              trailing: ElevatedButton(
                onPressed: () => cart.addItem(item["name"], item["price"].toDouble()),
                child: const Text("Tambah"),
              ),
            ),
          );
        },
      ),
    );
  }
}

// --------------------------- CART PAGE ----------------------------
class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Keranjang")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.cart.length,
              itemBuilder: (context, index) {
                final item = cart.cart[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(item.name),
                    subtitle: Text("Rp ${item.price} x ${item.qty}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(icon: const Icon(Icons.remove_circle), onPressed: () => cart.removeItem(item.name)),
                        IconButton(icon: const Icon(Icons.add_circle), onPressed: () => cart.addItem(item.name, item.price)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(blurRadius: 5)]),
            child: Column(
              children: [
                Text("Total: Rp ${cart.totalPrice}", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => cart.clear(),
                  style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                  child: const Text("Checkout"),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

