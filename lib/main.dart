import 'package:flutter/material.dart';
import 'package:swiggy_clone/view_all.dart';
import 'package:swiggy_clone/_selected_item.dart';
import 'package:swiggy_clone/cart.dart';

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

  int _currentIndex = 0 ;
  List<String> Item_name = ['Home' , 'Wistlist' , 'Reorder' , 'Tracking Order'] ;
  List<Map<String ,String>> Cartitem = []  ;


  final List<String> _data_name = ["Combo", "Chicken", "Fries", "Drinks"];

  // Defined the sub-lists first
  final List<Map<String, String>> _data_combo = [
    {
      "title": "Chicken Combo",
      "restaurant": "KFC",
      "description": "Crispy fried chicken with fries and coke",
      "Image": "assets/images/combo.png",
      "price": "₹249"
    },
    {
      "title": "Garlic Bread Combo",
      "restaurant": "Domino's",
      "description": "Garlic bread + pasta + drink",
      "Image": "assets/images/combo2.png",
      "price": "₹199"
    },
    {
      "title": "Veg Burger Combo",
      "restaurant": "McDonald's",
      "description": "Veg burger + fries + soft drink",
      "Image": "assets/images/combo3.png",
      "price": "₹179"
    }
  ];

  final List<Map<String, String>> _data_chicken = [
    {
      "title": "Fried Chicken Leg",
      "restaurant": "KFC",
      "description": "Crispy golden fried chicken leg piece",
      "Image": "assets/images/legs.png",
      "price": "₹89"
    },
    {
      "title": "Spicy Chicken Wings",
      "restaurant": "Wingstop",
      "description": "6 pieces hot & spicy chicken wings",
      "Image": "assets/images/legs2.png",
      "price": "₹129"
    },
    {
      "title": "Grilled Chicken Breast",
      "restaurant": "Chili's",
      "description": "Juicy grilled chicken breast with herbs",
      "Image": "assets/images/grilledchicken.png",
      "price": "₹169"
    }
  ];

  final List<Map<String, String>> _data_fries = [
    {
      "title": "Regular Fries",
      "restaurant": "McDonald's",
      "description": "Classic golden french fries",
      "Image": "assets/images/fries1.png",
      "price": "₹49"
    },
    {
      "title": "Spicy Masala Fries",
      "restaurant": "Chaat Corner",
      "description": "Fries tossed with Indian spices",
      "Image": "assets/images/fries2.png",
      "price": "₹69"
    },
    {
      "title": "Loaded Cheese Fries",
      "restaurant": "Burger King",
      "description": "Fries topped with cheese & sauce",
      "Image": "assets/images/fries3.png",
      "price": "₹99"
    }
  ];

  final List<Map<String, String>> _data_drinks = [
    {
      "title": "Hot Cappuccino",
      "restaurant": "Starbucks",
      "description": "Rich frothy coffee with milk",
      "Image": "assets/images/coffee.png",
      "price": "₹89"
    },
    {
      "title": "Coca Cola 500ml",
      "restaurant": "McDonald's",
      "description": "Chilled classic cola drink",
      "Image": "assets/images/drink1.png",
      "price": "₹59"
    },
    {
      "title": "Fanta Orange 500ml",
      "restaurant": "KFC",
      "description": "Bubbly orange flavored soda",
      "Image": "assets/images/drink2.png",
      "price": "₹59"
    },
    {
      "title": "Fresh Lime Soda",
      "restaurant": "Street Food",
      "description": "Refreshing lime soda with mint",
      "Image": "assets/images/limesoda.png",
      "price": "₹45"
    }
  ];

  late final List<List<Map<String, String>>> _allCategories = [_data_combo , _data_chicken , _data_fries , _data_drinks]  ;



  @override
  void initState(){
    super.initState() ;
  }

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
        actions:  [
          InkWell(onTap: (){
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Cartview(
                    cartItems: Cartitem ,
                ),
              ),
            );
          } , child: Icon(Icons.shopping_cart_outlined, color: Colors.black, size: 28)),
          const SizedBox(width: 15),
          const Icon(Icons.person_outline, color: Colors.black, size: 28),
          const SizedBox(width: 15),
        ],
      ),
      body:
        IndexedStack(
          index : _currentIndex ,
          children: [
            _homeScreen() ,
            _wishlist() ,
            _history() ,
            _setting() ,
          ],
        ) ,
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex ,
        onTap: (index){
            setState(() {
              _currentIndex = index ;
            });
        },
        selectedItemColor: Colors.lightBlueAccent,
        unselectedItemColor: Colors.grey,
        items:const [
          BottomNavigationBarItem(icon: Icon(Icons.home) , label: "Home") ,
          BottomNavigationBarItem(icon: Icon(Icons.favorite) , label: "Wistlist") ,
          BottomNavigationBarItem(icon: Icon(Icons.history) , label: "History") ,
          BottomNavigationBarItem(icon: Icon(Icons.settings) , label: "Setting") ,
        ],
      ),

    );
  }

  // MainScreen Home

  Widget _homeScreen(){
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Search your meal",
                prefixIcon: Icon(Icons.delivery_dining),
                suffixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _data_name.length,
                scrollDirection: Axis.vertical,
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
                              _data_name[product_index],
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.lightBlueAccent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ViewAll(
                                      categoryName: _data_name[product_index], // Pass the title (e.g., "Combo")
                                      items: _allCategories[product_index],
                                      allcategories: _allCategories ,
                                      categories_name: _data_name,
                                      // Pass the list of food items
                                    ),
                                  ),
                                );
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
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
                            itemCount: _allCategories[product_index].length,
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
                                  onTap: (){
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Selecteditem(
                                          categoryName: _data_name[product_index],
                                          items: _allCategories[product_index][item_index],
                                          all_categories: _allCategories ,
                                          categoriesName: _data_name,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Column(
                                    children: [
                                      Container(
                                        margin: const EdgeInsets.only(top: 10),
                                        height: 110,
                                        width: 140,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                          boxShadow: [BoxShadow(blurStyle: BlurStyle.outer , blurRadius: 6 , spreadRadius: 5)]
                                        ),
      
                                        child: Image.asset( _allCategories[product_index][item_index]['Image']!),
                                      ),
                                      SizedBox(height: 10),
      
                                      // Price and Name of the items
                                      Row(
                                        children: [
                                          Text('\$' , style: TextStyle(fontSize: 15 , fontWeight: FontWeight.bold),) ,
                                          Align(alignment: Alignment.topLeft , child: Text(_allCategories[product_index][item_index]["price"]! , style: TextStyle(fontSize: 15 , fontWeight: FontWeight.bold),)),
                                        ],
                                      ) ,
                                      Align(alignment: Alignment.bottomLeft , child: Text(_allCategories[product_index][item_index]["title"]! , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 20 , ) , overflow: TextOverflow.ellipsis,) ,) ,
      
                                      SizedBox(height: 5,) ,
      
                                      // Add to card
                                      InkWell(
                                        onTap: (){
                                          setState(() {
                                            // Add the map to your cart list
                                            Cartitem.add(_allCategories[product_index][item_index]);
                                          });
      
      
                                        },
                                        child: Container(
                                          height : 30 ,
                                          width : 100 ,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10) ,
                                            color: Colors.lightBlueAccent
                                          ),
                                          child: Center(child: Text("Add" , style: TextStyle(fontSize: 15 , fontWeight: FontWeight.bold),)),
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
            ),
          ],
        ),
      ),
    );
  }


  Widget _wishlist(){
    return Center(
        child: Container(height: 30 , width: 90, color: Colors.black,
          child: Text(Item_name[_currentIndex]),)) ;
  }

  Widget _history(){
    return Center(child: Container(height: 30 , width: 90, color: Colors.black, child: Text(Item_name[_currentIndex]),)) ;
  }
  Widget _setting(){
    return Center(child: Container(height: 30 , width: 90, color: Colors.black, child: Text(Item_name[_currentIndex]),)) ;
  }

}