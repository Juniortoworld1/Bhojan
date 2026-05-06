import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: FoodAppHome(),
  ));
}

// Renamed to follow standard Flutter naming conventions (PascalCase)
class FoodAppHome extends StatefulWidget {
  const FoodAppHome({super.key});

  @override
  State<FoodAppHome> createState() => _FoodAppHomeState();
}

class _FoodAppHomeState extends State<FoodAppHome> {
  final PageController control = PageController(viewportFraction: 0.9);
  double _current = 0.0; // Initialized to 0.0 to match the first page index

  final List<String> _data_name = ["Combo", "Chicken", "Fries", "Drinks"];

  // Defined the sub-lists first
  final List<Map<String, String>> _data_combo = [
    {"title": "Chicken Combo", "Image": "assets/images/combo.png", "price": "12"},
    {"title": "Garlic Combo", "Image": "assets/images/combo2.png", "price": "15"}
  ];

  final List<Map<String, String>> _data_chicken = [
    {"title": "Fried Leg", "Image": "assets/images/legs.png", "price": "8"},
    {"title": "Wings", "Image": "assets/images/legs2.png", "price": "10"},
    {"title": "Grilled", "Image": "assets/images/grilledchicken.png", "price": "14"}
  ];

  final List<Map<String, String>> _data_fries = [
    {"title": "Regular Fries", "Image": "assets/images/fries1.png", "price": "5"},
    {"title": "Spicy Fries", "Image": "assets/images/fries2.png", "price": "6"},
    {"title": "Cheese Fries", "Image": "assets/images/fries3.png", "price": "7"}
  ];

  final List<Map<String, String>> _data_drinks = [
    {"title": "Coffee", "Image": "assets/images/coffee.png", "price": "4"},
    {"title": "Coke", "Image": "assets/images/drink1.png", "price": "3"},
    {"title": "Fanta", "Image": "assets/images/drink2.png", "price": "3"},
  ];

  // late final allows us to group these lists after they are created
  late final List<List<Map<String, String>>> _allCategories;

  @override
  void initState() {
    super.initState();
    // 1. Properly initialize the combined list
    _allCategories = [
      _data_combo,
      _data_chicken,
      _data_fries,
      _data_drinks,
    ];

    control.addListener(() {
      setState(() {
        _current = control.page!;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          "Swiggy",
          style: TextStyle(
              fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blueAccent),
        ),
        actions: const [
          Icon(Icons.shopping_cart_outlined, color: Colors.black, size: 28),
          SizedBox(width: 15),
          Icon(Icons.person_outline, color: Colors.black, size: 28),
          SizedBox(width: 15),
        ],
      ),
      body: PageView.builder(
          controller: control,
          scrollDirection: Axis.vertical,
          itemCount: _data_name.length,
          itemBuilder: (context, index) {
            final position = index - _current;
            return _brain_pageview(index, position);
          }),
    );
  }

  Widget _brain_pageview(int index, double position) {
    double scale = 1.0 - (position.abs() * 0.2).clamp(0.0, 0.4);
    double opacity = 1.0 - (position.abs() * 0.4).clamp(0.0, 0.8);
    double rotation = position * 0.3; // Reduced rotation for better visibility

    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..translate(0.0, position * 100)
        ..rotateZ(rotation)
        ..scale(scale),
      child: Opacity(
        opacity: opacity,
        child: Container(
            margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 15,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_data_name[index],
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      )),
                  const SizedBox(height: 10),
                  // 2. FIXED: Wrapped inner PageView in Expanded to prevent unbounded height error
                  Expanded(
                    child: PageView.builder(
                        itemCount: _allCategories[index].length, // 3. FIXED: Added missing itemCount
                        controller: PageController(viewportFraction: 1),
                        itemBuilder: (context, item_index) {
                          return _item_page(_allCategories[index][item_index]);
                        }),
                  )
                ],
              ),
            )),
      ),
    );
  }

  Widget _item_page(Map<String, String> item) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                margin: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [BoxShadow(blurRadius: 10 , blurStyle: BlurStyle.outer , spreadRadius: 5 , color: Colors.black)]
                ),
                child: Image.asset(
                  item['Image']!,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.fastfood, size: 60, color: Colors.grey),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(

              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.blueAccent.withOpacity(0.1),
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(25)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item['title']!,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      Text("\$${item['price']}",
                          style: const TextStyle(
                              fontSize: 14,
                              color: Colors.blueAccent,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.blueAccent,
                    child: Icon(Icons.add, color: Colors.white, size: 20),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    control.dispose();
    super.dispose();
  }
}