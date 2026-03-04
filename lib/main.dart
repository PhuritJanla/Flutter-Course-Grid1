import 'package:flutter/material.dart';

void main() {
  runApp(const CafeApp());
}

/// APP MAIN
class CafeApp extends StatelessWidget {
  const CafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coffee Menu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6F4E37),
        ),
        fontFamily: "Arial",
        scaffoldBackgroundColor: const Color(0xFFF5EDE0),
      ),
      home: const CoffeeGridPage(),
    );
  }
}

/// DATA MODEL
class Coffee {
  final String id;
  final String name;
  final String size;
  final double price;
  final String image;

  Coffee({
    required this.id,
    required this.name,
    required this.size,
    required this.price,
    required this.image,
  });
}

/// MENU DATA
final List<Coffee> coffeeMenu = [
  Coffee(
    id: '1',
    name: 'Iced Latte',
    size: '16 oz',
    price: 85,
    image:
        'https://www.brighteyedbaker.com/wp-content/uploads/2024/03/Iced-Spanish-Latte-Recipe.jpg',
  ),
  Coffee(
    id: '2',
    name: 'Caramel Macchiato',
    size: '16 oz',
    price: 95,
    image:
        'https://dinnerthendessert.com/wp-content/uploads/2023/10/Caramel-Macchiato-10.jpg',
  ),
  Coffee(
    id: '3',
    name: 'Mocha',
    size: '16 oz',
    price: 100,
    image:
        'https://ichef.bbci.co.uk/food/ic/food_16x9_1600/recipes/the_perfect_mocha_coffee_29100_16x9.jpg',
  ),
  Coffee(
    id: '4',
    name: 'Americano',
    size: '12 oz',
    price: 75,
    image:
        'https://loveincrediblerecipes.com/wp-content/uploads/2023/12/nespresso-americano-1200x1200-1.jpg',
  ),
];

/// MAIN PAGE
class CoffeeGridPage extends StatefulWidget {
  const CoffeeGridPage({super.key});

  @override
  State<CoffeeGridPage> createState() => _CoffeeGridPageState();
}

class _CoffeeGridPageState extends State<CoffeeGridPage> {
  Coffee? _selectedCoffee;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final width = constraints.maxWidth;
      final bool isMobile = width < 600;
      final bool isTablet = width >= 600 && width < 900;
      final bool isWide = width >= 900;

      final int columns = isMobile
          ? 1
          : isTablet
              ? 2
              : 3;

      return Scaffold(
        appBar: AppBar(
          elevation: 8,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF4B2E24),
                  Color(0xFF6F4E37),
                  Color(0xFFB08968),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          title: const Text(
            "☕ Cafe Menu",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: Colors.white,
            ),
          ),
        ),
        body: isWide && _selectedCoffee != null
            ? _wideLayout(columns)
            : _grid(columns),
      );
    });
  }

  Widget _grid(int count) {
    return GridView.builder(
      padding: const EdgeInsets.all(14),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: count,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 0.72,
      ),
      itemCount: coffeeMenu.length,
      itemBuilder: (context, index) => _CoffeeCard(
        coffee: coffeeMenu[index],
        isSelected: _selectedCoffee?.id == coffeeMenu[index].id,
        onTap: () {
          setState(() => _selectedCoffee = coffeeMenu[index]);
          if (MediaQuery.of(context).size.width < 900) {
            _showDetail(context, coffeeMenu[index]);
          }
        },
      ),
    );
  }

  Widget _wideLayout(int count) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: _grid(2),
        ),
        const VerticalDivider(width: 1),
        Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: _CoffeeDetailPanel(coffee: _selectedCoffee!),
          ),
        )
      ],
    );
  }

  void _showDetail(BuildContext context, Coffee coffee) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        insetPadding: const EdgeInsets.all(20),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: _CoffeeDetailPanel(coffee: coffee),
        ),
      ),
    );
  }
}

/// CARD WITH ANIMATION
class _CoffeeCard extends StatefulWidget {
  final Coffee coffee;
  final VoidCallback onTap;
  final bool isSelected;

  const _CoffeeCard({
    required this.coffee,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  State<_CoffeeCard> createState() => _CoffeeCardState();
}

class _CoffeeCardState extends State<_CoffeeCard> {
  double scale = 1.0;

  void tapDown(_) => setState(() => scale = 0.95);
  void tapUp(_) => setState(() => scale = 1.0);

  @override
  Widget build(BuildContext context) {
    final coffee = widget.coffee;

    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: tapDown,
      onTapUp: tapUp,
      onTapCancel: () => tapUp(null),
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 120),
        child: Card(
          color: const Color(0xFFF7E8D5),
          elevation: widget.isSelected ? 14 : 6,
          shadowColor: Colors.brown.withOpacity(0.4),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(18)),
                  child: Image.network(
                    coffee.image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  children: [
                    Text(coffee.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 17)),
                    Text(
                      coffee.size,
                      style: const TextStyle(
                          fontSize: 13, color: Colors.brown),
                    ),
                    const SizedBox(height: 4),
                    Text("${coffee.price} ฿",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.brown)),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

/// DETAIL
class _CoffeeDetailPanel extends StatelessWidget {
  final Coffee coffee;

  const _CoffeeDetailPanel({required this.coffee});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          coffee.name,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Color(0xFF4B2E24),
          ),
        ),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.network(
            coffee.image,
            height: 220,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 20),
        Text("📌 Size: ${coffee.size}",
            style: const TextStyle(fontSize: 18)),
        Text("💵 Price: ${coffee.price} ฿",
            style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.brown)),
        const SizedBox(height: 28),
        Center(
          child: ElevatedButton.icon(
            onPressed: () =>
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text("🛒 Added: ${coffee.name}"),
            )),
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text("Order Now"),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6F4E37),
              foregroundColor: Colors.white,
              padding:
                  const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18)),
            ),
          ),
        )
      ],
    );
  }
}
