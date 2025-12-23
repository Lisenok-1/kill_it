import 'package:flutter/material.dart';
import 'favorites.dart';
import 'cart.dart';
import 'profile.dart';
import 'search.dart';
import 'product_detail.dart';
import 'app_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/images/фон.png',
                  fit: BoxFit.fill,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 360),
                  const SizedBox(height: 220),
                  const _SectionTitle('ХИТЫ'),
                  const SizedBox(height: 12),
                  const _ProductsRow(),
                  const SizedBox(height: 50),
                  const _SectionTitle('НОВИНКИ'),
                  const SizedBox(height: 12),
                  const _ProductsRow(),
                  const SizedBox(height: 50),
                  const _SectionTitle('VIVIENNE SABO'),
                  const SizedBox(height: 12),
                  const _ProductsRow(),
                  const SizedBox(height: 24),
                  const SizedBox(height: 5),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const _BottomNavBar(),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 45,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}

class _ProductsRow extends StatelessWidget {
  const _ProductsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 370,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: 4,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final codes = ['#001', '#002', '#003', '#004'];
          final code = codes[index % codes.length];

          return _ProductCard(
            code: code,
            rating: '4.9',
            name: 'кремовые румяна',
            subtitle: 'synara blush',
            price: '399 ₽',
            oldPrice: '799 ₽',
          );
        },
      ),
    );
  }
}

class _ProductCard extends StatefulWidget {
  final String code;
  final String rating;
  final String name;
  final String subtitle;
  final String price;
  final String oldPrice;

  const _ProductCard({
    super.key,
    required this.code,
    required this.rating,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.oldPrice,
  });

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<_ProductCard> {
  bool isFavorite = false;
  bool inCart = false;

  AppProduct get _product => AppProduct(
    id: widget.code,
    name: widget.name,
    subtitle: widget.subtitle,
    price: widget.price,
    priceValue: 399,
  );

  void _toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
      if (isFavorite) {
        AppState.favorites.add(_product);
      } else {
        AppState.favorites.removeWhere((p) => p.id == _product.id);
      }
    });
  }

  void _toggleCart() {
    setState(() {
      inCart = !inCart;
      if (inCart) {
        AppState.cart.add(_product);
      } else {
        AppState.cart.removeWhere((p) => p.id == _product.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(

      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(
              product: _product,
            ),
          ),
        );
      },
      child: Container(
        width: 190,
        height: 370,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
        ),
        child: ClipRRect(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 200,
                width: double.infinity,
                child: Stack(
                  children: [
                    Image.asset(
                      'assets/images/карточка.png',
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: _toggleFavorite,
                        child: Icon(
                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                color: const Color(0xFF2A0000),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            border:
                            Border.all(color: Colors.white70, width: 1),
                          ),
                          child: Text(
                            widget.code,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.star,
                            size: 14, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(
                          widget.rating,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: _toggleCart,
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: inCart
                                    ? Colors.greenAccent
                                    : Colors.white,
                                width: 1.2,
                              ),
                              color: inCart
                                  ? Colors.white24
                                  : Colors.transparent,
                            ),
                            child: Icon(
                              Icons.shopping_bag_outlined,
                              color: inCart
                                  ? Colors.greenAccent
                                  : Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.name,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      widget.subtitle,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Text(
                          widget.price,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          widget.oldPrice,
                          style: const TextStyle(
                            color: Colors.white38,
                            fontSize: 14,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SearchScreen(),
                    ),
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
                      builder: (context) => const HomeScreen(),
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
