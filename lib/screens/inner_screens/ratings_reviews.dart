import 'package:flutter/material.dart';

class RatingReviewScreen extends StatefulWidget {
  const RatingReviewScreen({super.key,});

  @override
  State<RatingReviewScreen> createState() => RatingReviewScreenState();
}

class RatingReviewScreenState extends State<RatingReviewScreen> {
  String selectedFilter= "All";
  final filters=["All", "5 ⭐", "4 ⭐", "3 ⭐", "2 ⭐", "1 ⭐"];

  //vertical lines of ratings.
  Widget buildRatingBar(int rating){
    final percentage = {
      5: 0.65,
      4: 0.20,
      3: 0.10,
      2: 0.03,
      1: 0.02,
    }[rating]!;

    
    return Padding(
        padding: EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            Text(
              rating.toString(),
              style: TextStyle(
                fontSize: 12,
                color: Colors.purple,
              ),
            ),
            SizedBox(
              width: 8,
            ),
            Icon(
                Icons.star,
                color: Colors.yellow,
                size: 10,
            ),
            SizedBox(
              width: 8,
            ),
            Expanded(child: Stack(
              children: [
                Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.black12,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                FractionallySizedBox(
                   widthFactor: percentage,
                   child: Container(
                     height: 4,
                     decoration: BoxDecoration(
                       color: Colors.yellow,
                       borderRadius: BorderRadius.circular(2),
                     ),
                   ),
                ),
              ],
            ),
            ),
            SizedBox(
              width: 8,
            ),
            Text('${(percentage * 100).toInt()}'),
          ],
        ),
    );
  }
  
  Widget buildReactionButton(IconData icon, String count){
    return InkWell(
      onTap: (){},
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.black12
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 16,
              color: Colors.black,
            ),
            SizedBox(width: 4,),
            Text(count,
               style: TextStyle(
                 color: Colors.black,
               ),
            )
          ],
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
          appBar: AppBar(
            title: Text(
              "Ratings & Reviews",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            leading: IconButton(
                onPressed: (){
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back_ios_new)
            ),
          ),
          //allows design different types of scrollable componants, not just a single type like ListView
          body: CustomScrollView(
            //contains the different scrollable componants
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                     Container(
                       margin: EdgeInsets.all(16),
                       padding: EdgeInsets.all(16),
                       decoration: BoxDecoration(
                         color: Colors.white,
                         borderRadius: BorderRadius.circular(16),
                         boxShadow: [
                           BoxShadow(
                             //black color with 95% transparancy
                             color: Colors.black.withOpacity(0.05),
                             //spreading of the shadow
                             blurRadius:2,
                             //the position of the shadow(horizantal(right || left) or vertical(Bottom || up))
                             offset: Offset(0, 5),
                           ),
                         ],
                       ),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Column(
                                  children: [
                                         Text(
                                           "4.8",
                                           style: TextStyle(
                                             color: Colors.black,
                                             fontSize: 49,
                                             fontWeight: FontWeight.bold,
                                           ),
                                         ),
                                         SizedBox(height: 8,),
                                         Row(
                                           mainAxisAlignment: MainAxisAlignment.center,
                                           children:
                                             List.generate(
                                                   5,
                                                   (index){
                                                     return Icon(
                                                       //starts from 0(4 is the fiveth star)
                                                       index<4
                                                           ? Icons.star
                                                           : Icons.star_half,
                                                       color: Colors.yellow,
                                                       size: 24,
                                                     );
                                                   },
                                             ),
                                         ),
                                         SizedBox(height: 8,),
                                         Text(
                                             "Based on (256) Reviews",
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 10,
                                              ),
                                         ),
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 3,
                                child: Column(
                                 //The first part generates ratings from 5 stars to 1, then reverse them from 1 to 5.
                                 children: List.generate(5, (index) => buildRatingBar(5-index),
                                 ).reversed.toList(),
                                 ),
                              ),
                            ],
                          ),
                        ],
                      ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: filters.map((filter){
                        final isSelected = selectedFilter == filter;
                        return Padding(
                               padding: EdgeInsets.only(right: 8),
                               //create a chip for each element in the list
                               child: FilterChip(
                                   // first attribut uses to know if the current element is selected or not
                                   // default selected element is "All" filter, so the other filters will be non selected by default.
                                   selected: isSelected,
                                   //The label of the filter is extracted from the list of filters.
                                   label: Text(filter),
                                   onSelected: (selected){
                                     //when the chip is selected, selectedFilter variable will be changed to the current filter
                                     setState(() {
                                       selectedFilter= filter;
                                     });
                                   },
                                   //The color changes from white to purple, when the filter is selected.
                                   selectedColor: Colors.purple,
                                   checkmarkColor: Colors.white,
                               ),
                        );
                        //the result will be a list
                      }).toList(),
                    ),
                  ) ,
                  ],
                ),  
              ),
              SliverPadding(padding: EdgeInsetsDirectional.all(16),
              //like ListView.builder but works within CustomScrollView
              sliver: SliverList(delegate: SliverChildBuilderDelegate((context,index) {
                return Container(
                  margin: EdgeInsets.only(bottom: 16),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                       BoxShadow(
                           color: Colors.black,
                           blurRadius: 6,
                           offset: Offset(0,3),
                       ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Row(
                         children: [
                           CircleAvatar(
                             radius: 20,
                             backgroundColor: Colors.purple,
                             child: Text(
                               "NK",
                               style: TextStyle(
                                 color: Colors.white,
                                 fontWeight: FontWeight.bold,
                               ),
                             ),
                           ),
                           SizedBox(width: 12,),
                           Expanded(child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Kassama Nouha",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Row(
                                  children: List.generate(5, (index){
                                    return Icon(Icons.star,
                                      size: 16,
                                      color: Colors.yellow,
                                    );
                                  }
                                  )
                                ),
                              ],
                           ),
                           ),
                           Column(
                             crossAxisAlignment: CrossAxisAlignment.end,
                             children: [
                               Text(
                                 "2 days ago",
                                 style: TextStyle(
                                   color: Colors.black,
                                 ),
                               ),
                               Text(
                                 "Verified Purchase",
                                 style: TextStyle(
                                   color: Colors.green,
                                   fontSize: 12,
                                 ),
                               ),
                             ],
                           ),
                         ],
                       ),
                       SizedBox(height: 12,),
                       Text(
                         "The product has perfect fit and good qualiy",
                         style: TextStyle(
                           color: Colors.black,
                           fontWeight: FontWeight.bold,
                           fontSize: 16,
                         ),
                       ),
                      SizedBox(height: 12,),
                      Text(
                        "This product stands out for its excellent quality, reliable performance, and great value—highly recommended for anyone looking for a dependable choice",
                        style: TextStyle(
                          color: Colors.black,
                          height: 1.5,
                        ),
                      ),
                      SizedBox(height: 16,),
                      Row(
                        children: [
                          buildReactionButton(
                              //specified icon, with the number of icon's elements
                              Icons.thumb_up_alt_outlined,
                              "24"
                          ),
                          SizedBox(width: 16,),
                          buildReactionButton(
                              Icons.thumb_down_alt_outlined,
                              "2"
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
                childCount: 5,
              )
              ),
              ),
            ],
          ),
          
          floatingActionButton: FloatingActionButton.extended(
            onPressed: (){},
            label: Text("Write a review"),
            icon: Icon(Icons.rate_review_outlined),
            backgroundColor: Colors.purple,
          ),
    );
  }
}