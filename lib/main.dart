
import 'package:flutter/material.dart';
import 'screens/home_page.dart';

void main() {
  runApp(const ShoplyApp());
}

class ShoplyApp extends StatelessWidget {
  const ShoplyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shoply',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F8FC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6558D3),
        ),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}



class _HomePageState extends State<HomePage> {
  int selectedCategory = 0;
  int selectedIndex = 0;

  final categories = [
    'Tout',
    'Mode',
    'Électronique',
    'Maison',
    'Beauté',
  ];

  final products = [
    {
      'name': 'Casque Bluetooth',
      'category': 'Électronique',
      'price': '349 DH',
      'icon': Icons.headphones,
      'color': Color(0xFFEAE7FF),
    },
    {
      'name': 'Sac élégant',
      'category': 'Mode',
      'price': '259 DH',
      'icon': Icons.shopping_bag_outlined,
      'color': Color(0xFFFFE9E4),
    },
    {
      'name': 'Montre connectée',
      'category': 'Électronique',
      'price': '499 DH',
      'icon': Icons.watch_outlined,
      'color': Color(0xFFE2F3EF),
    },
    {
      'name': 'Lampe moderne',
      'category': 'Maison',
      'price': '189 DH',
      'icon': Icons.light_outlined,
      'color': Color(0xFFFFF1D9),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredProducts = selectedCategory == 0
        ? products
        : products
        .where((product) =>
    product['category'] == categories[selectedCategory])
        .toList();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // En-tête
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6558D3),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.shopping_bag_outlined,
                      color: Colors.white,
                      size: 25,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Shoply',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF25233A),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_none),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.shopping_cart_outlined),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Bienvenue
              const Text(
                'Bonjour 👋',
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF88869A),
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Découvrez nos produits',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF25233A),
                ),
              ),

              const SizedBox(height: 22),

              // Recherche
              TextField(
                decoration: InputDecoration(
                  hintText: 'Rechercher un produit...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Bannière promotionnelle
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF6558D3),
                      Color(0xFF9185EF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'OFFRE SPÉCIALE',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 9),
                    const Text(
                      'Jusqu’à -30 %\nsur vos favoris !',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'Découvrir',
                        style: TextStyle(
                          color: Color(0xFF6558D3),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Catégories
              const Text(
                'Catégories',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF25233A),
                ),
              ),
              const SizedBox(height: 14),

              SizedBox(
                height: 42,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) =>
                  const SizedBox(width: 9),
                  itemBuilder: (context, index) {
                    final selected = selectedCategory == index;

                    return ChoiceChip(
                      label: Text(categories[index]),
                      selected: selected,
                      onSelected: (_) {
                        setState(() {
                          selectedCategory = index;
                        });
                      },
                      selectedColor: const Color(0xFF6558D3),
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: selected
                            ? Colors.white
                            : const Color(0xFF55536A),
                        fontWeight: FontWeight.w600,
                      ),
                      side: BorderSide.none,
                    );
                  },
                ),
              ),

              const SizedBox(height: 26),

              // Produits
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Produits populaires',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF25233A),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Voir tout'),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredProducts.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 0.76,
                ),
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];

                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: product['color'] as Color,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              product['icon'] as IconData,
                              size: 65,
                              color: const Color(0xFF6558D3),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          product['name'] as String,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          product['price'] as String,
                          style: const TextStyle(
                            color: Color(0xFF6558D3),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),

      // Navigation inférieure
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Accueil',
          ),
          NavigationDestination(
            icon: Icon(Icons.category_outlined),
            label: 'Catégories',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            label: 'Favoris',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}




































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































