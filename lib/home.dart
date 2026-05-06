import 'package:flutter/cupertino.dart';

class HomeScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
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
                                        categoryName: _data_name[product_index], // Pass the title (e.g., "Combo")
                                        items: _allCategories[product_index][item_index],
                                        all_categories: _allCategories ,
                                        // Pass the list of food items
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
                                    Container(
                                      height : 30 ,
                                      width : 100 ,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10) ,
                                          color: Colors.lightBlueAccent
                                      ),
                                      child: Center(child: Text("Add" , style: TextStyle(fontSize: 15 , fontWeight: FontWeight.bold),)),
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
    );
  }

}