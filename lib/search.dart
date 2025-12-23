import 'package:flutter/material.dart';
import 'favorites.dart';
import 'cart.dart';
import 'profile.dart';
import 'home.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/поиск.png',
            fit: BoxFit.cover,
          ),
          SafeArea(
            child: Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 64,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white.withOpacity(0.05),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.4),
                        width: 1,
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        const Icon(Icons.search,
                            color: Colors.white70, size: 24),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: TextField(
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                            ),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: 'найти',
                              hintStyle: TextStyle(
                                color: Colors.white54,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                        const Icon(Icons.photo_camera_outlined,
                            color: Colors.white70, size: 24),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 3,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      children: const [
                        _CategoryTile(imagePath: 'assets/images/новый год.png'),
                        _CategoryTile(imagePath: 'assets/images/для лица.png'),
                        _CategoryTile(imagePath: 'assets/images/для души.png'),
                        _CategoryTile(imagePath: 'assets/images/помада.png'),
                        _CategoryTile(imagePath: 'assets/images/тушь.png'),
                        _CategoryTile(imagePath: 'assets/images/духи.png'),
                        _CategoryTile(imagePath: 'assets/images/новый год.png'),
                        _CategoryTile(imagePath: 'assets/images/для лица.png'),
                        _CategoryTile(imagePath: 'assets/images/для души.png'),
                        _CategoryTile(imagePath: 'assets/images/помада.png'),
                        _CategoryTile(imagePath: 'assets/images/тушь.png'),
                        _CategoryTile(imagePath: 'assets/images/духи.png'),
                        _CategoryTile(imagePath: 'assets/images/новый год.png'),
                        _CategoryTile(imagePath: 'assets/images/для лица.png'),
                        _CategoryTile(imagePath: 'assets/images/для души.png'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const _BottomNavBar(),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  final String imagePath;

  const _CategoryTile({
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // TODO: переход в категорию по картинке
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/панелька.png',
            fit: BoxFit.cover,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _NavItem(
                icon: Icons.search,
                onTap: () {
                  Navigator.popUntil(
                    context,
                        (route) => route.isFirst,
                  );
                },
              ),
              _NavItem(
                icon: Icons.favorite_border,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FavoritesScreen(),
                    ),
                  );
                },
              ),
              _NavItem(
                icon: Icons.brush,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CartScreen(),
                    ),
                  );
                },
              ),
              _NavItem(
                icon: Icons.shopping_bag_outlined,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CartScreen(),
                    ),
                  );
                },
              ),
              _NavItem(
                icon: Icons.person_outline,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _NavItem({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Icon(icon, color: Colors.white, size: 24),
    );
  }
}
