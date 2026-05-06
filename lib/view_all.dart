import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:swiggy_clone/_selected_item.dart';
void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ViewAll.noParams(),
  ));
}

class ViewAll extends StatefulWidget {
  final String categoryName;
  final List<Map<String, String>> items;
  final List<List<Map<String, String>>> allcategories ;
  final List<String> categories_name ;
  const ViewAll.noParams({super.key}) : categoryName = '', items = const [] , allcategories = const [] , categories_name = const [] ;

  const ViewAll({
    super.key,
    required this.categoryName,
    required this.items,
    required this.allcategories ,
    required this.categories_name// Pass it as an optional param
  }) ;


  @override
  State<ViewAll> createState() => _Viewall();
}

class _Viewall extends State<ViewAll> {
  int _currentIndex = 0;
  List<String> Item_name = ['Home', 'Wistlist', 'Reorder', 'Tracking Order'];

  @override
  void initState() {
    super.initState();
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
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: Colors.lightBlueAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Wistlist"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Setting"),
        ],
      ),
    );
  }

  Widget _homeScreen() {
    return Padding(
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

          SizedBox(height: 8,) ,

          Row(children: [
            Text(
              widget.categoryName,
              style: TextStyle(
                fontSize: 30,
                color: Colors.lightBlueAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],) ,

          Expanded(
              child: Container(
                height: 50,
                child: ListView.builder(
                    itemCount: widget.items.length,
                    itemBuilder: (context , index){
                      return Container(
                        height: 200,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                SizedBox(
                                  height: 150,
                                  width: 150,
                                  child: Image.asset(widget.items[index]['Image']!),
                                ),
                                SizedBox(width: 16),
                                Expanded(
                                  child: InkWell(
                                    onTap: (){
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Selecteditem(
                                            categoryName: widget.categoryName,
                                            items: widget.items[index],
                                            all_categories: widget.allcategories ,
                                            categoriesName: widget.categories_name,// This extracts the Map at the current index
                                          ),
                                        ),
                                      );
                                    },
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(height: 16),
                                        Text(widget.items[index]['title']!,
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 25,
                                                overflow: TextOverflow.ellipsis)),
                                        SizedBox(height: 4),
                                        Text(
                                          widget.items[index]['restaurant']!,
                                          style: TextStyle(fontWeight: FontWeight.w500),
                                        ),
                                        Text(
                                          widget.items[index]['description']!,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Row(
                                          children: [
                                            Text(widget.items[index]['price']!,
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold, fontSize: 20)),
                                            Spacer(),
                                            ElevatedButton(
                                              onPressed: () {
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  SnackBar(content: Text("Added to cart!")),
                                                );
                                              },
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: Colors.blue, // Background color
                                                foregroundColor: Colors.white, // Text/Icon color
                                                elevation: 10, // Shadow elevation
                                                shadowColor: Colors.blue.withOpacity(0.5),
                                                padding:
                                                EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                              ),
                                              child: Text("ADD"),
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              width: double.infinity,
                              height: 2,
                              color: Colors.black,
                            )
                          ],
                        ),
                      );
                    }),
              ))  ,

        ],
      ),
    );
  }


  Widget _wishlist() {
    return Center(
      child: Container(
        height: 30,
        width: 90,
        color: Colors.black,
        child: Text(Item_name[_currentIndex]),
      ),
    );
  }

  Widget _history() {
    return Center(
      child: Container(
        height: 30,
        width: 90,
        color: Colors.black,
        child: Text(Item_name[_currentIndex]),
      ),
    );
  }

  Widget _setting() {
    return Center(
      child: Container(
        height: 30,
        width: 90,
        color: Colors.black,
        child: Text(Item_name[_currentIndex]),
      ),
    );
  }
}