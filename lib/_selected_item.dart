import 'package:flutter/material.dart';

// Note: Ensure your imports for ViewAll and Selecteditem match your file structure
// import 'package:swiggy_clone/view_all.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Selecteditem.noParams(),
  ));
}

class Selecteditem extends StatefulWidget {
  final String categoryName;
  final Map<String, dynamic> items;
  final List<List<Map<String, String>>> all_categories;
  final List<String> categoriesName;

  const Selecteditem({
    super.key,
    required this.categoryName,
    required this.items,
    required this.all_categories,
    required this.categoriesName,
  });


  const Selecteditem.noParams({super.key})
      : categoryName = '',
        items = const {},
        all_categories = const [],
        categoriesName = const [];

  @override
  State<Selecteditem> createState() => _SelecteditemState();
}

class _SelecteditemState extends State<Selecteditem> {
  int _currentIndex = 0;
  final List<String> itemNames = ['Home', 'Wishlist', 'Reorder', 'Tracking Order'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          "Bhojan",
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
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _homeScreen(),
          _wishlist(),
          _history(),
          _setting(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: Colors.lightBlueAccent,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Wishlist"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Setting"),
        ],
      ),
    );
  }


  Widget _homeScreen() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.09),
                    blurRadius: 20,
                    offset: Offset(0, 9),
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search your meal",
                  prefixIcon: Icon(Icons.delivery_dining, color: Colors.grey[600]),
                  suffixIcon: Icon(Icons.search, color: Colors.lightBlueAccent),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                ),
              ),
            ),
            SizedBox(height: 16),

            // Header
            if (widget.items.isNotEmpty)
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.lightBlueAccent.withOpacity(0.4), Colors.transparent],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(children: [
                  Text(
                    widget.items['title'] ?? "",
                    style: TextStyle(
                      fontSize: 28,
                      color: Color(0xFF1E293B),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ]),
              ),

            SizedBox(height: 16),

            // Main Product Details
            if (widget.items.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 220,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blueAccent.withOpacity(0.2),
                          blurRadius: 30,
                          offset: Offset(0, 12),
                        ),
                      ],
                    ),
                    child: Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(28),
                        child: Stack(
                          children: [
                            Image.asset(widget.items["Image"] ?? "", fit: BoxFit.cover),
                            Positioned(
                              top: 16,
                              right: 16,
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(colors: [Colors.orangeAccent, Colors.deepOrange]),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text(
                                  widget.items['price'] ?? "",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 20,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.items['title'] ?? "",
                                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
                              ),
                              Text(widget.items['description'] ?? ""),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            foregroundColor: Colors.white,
                            minimumSize: Size(double.infinity, 52),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          child: Text("Order"),
                        ),
                      ),
                      SizedBox(width: 12),
                      Container(
                        height: 52, width: 52,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                        child: Icon(Icons.favorite_border),
                      )
                    ],
                  ),
                ],
              ),

            SizedBox(height: 16),

            // Categories ListView (Now Scrollable with the page)
            ListView.builder(
              itemCount: widget.all_categories.length,
              shrinkWrap: true, // IMPORTANT
              physics: NeverScrollableScrollPhysics(), // IMPORTANT
              itemBuilder: (context, product_index) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            widget.categoriesName[product_index],
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.lightBlueAccent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          InkWell(
                            onTap: () {}, // Your view all logic
                            child: Row(
                              children: [
                                Text("View all", style: TextStyle(fontSize: 15)),
                                Icon(Icons.arrow_forward_ios, size: 15),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Container(
                        height: 250,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: widget.all_categories[product_index].length,
                          itemBuilder: (context, item_index) {
                            return Container(
                              width: 190,
                              margin: EdgeInsets.only(right: 12),
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.2),
                                    blurRadius: 8,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Selecteditem(
                                          categoryName: widget.categoryName,
                                          items: widget.all_categories[product_index][item_index],
                                          all_categories: widget.all_categories ,
                                          categoriesName: widget.categoriesName,
                                        ),
                                      )
                                  ) ;
                                }, // Your navigation logic
                                child: Column(
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.only(top: 10),
                                      height: 110,
                                      width: 140,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [
                                          BoxShadow(
                                            blurStyle: BlurStyle.outer,
                                            blurRadius: 6,
                                            spreadRadius: 5,
                                          )
                                        ],
                                      ),
                                      child: Image.asset(widget.all_categories[product_index][item_index]['Image']!),
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Text(
                                          widget.all_categories[product_index][item_index]["price"]!,
                                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                    Align(
                                      alignment: Alignment.bottomLeft,
                                      child: Text(
                                        widget.all_categories[product_index][item_index]["title"]!,
                                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    // --- RESTORED ADD BUTTON ---
                                    Container(
                                      height: 30,
                                      width: 100,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.lightBlueAccent,
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Add",
                                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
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
    );
  }
  // Placeholder Widgets for other tabs
  Widget _wishlist() => Center(child : Text("hello world " )) ;


  Widget _history() => const Center(child: Text("History Page"));
  Widget _setting() => const Center(child: Text("Settings Page"));
}