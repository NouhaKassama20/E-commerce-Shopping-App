import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:online_stores_app/providers/productProvider.dart';
import 'package:online_stores_app/providers/wishlist_provider.dart';
import 'package:online_stores_app/screens/inner_screens/dashboard_screen.dart';
import '../screens/cart.dart';
import '../screens/profile.dart';
import 'package:shimmer/shimmer.dart';
import 'widgets/product/LatestArrivalProductsWidget.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),], child: const MyApp(),),);}class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    title: 'online stores app',
    theme: ThemeData(
    primarySwatch: Colors.blue,
    ),
    home: const homePage(title: 'Home page'),
    );
  }
}


//Construct the containers of the home page (stores)
//each store has its destination page, that will be pushed into it, after pressing
Widget _buildButton(BuildContext context, String text, IconData icon, Color color, String pageVariable) {
  Widget destinationPage;

  if (pageVariable == "appelStore") {
    destinationPage = AppelStorePage();
  } else if (pageVariable == "paramedical") {
    destinationPage = diagnosticMachinesStore();
  } else if (pageVariable == "camera") {
    destinationPage = AppelStorePage();
  } else if (pageVariable == "fitness") {
    destinationPage = AppelStorePage();
  } else {
    destinationPage = AppelStorePage(); // Default page
  }

  return Container(
    width: 200,
    padding: EdgeInsets.all(16.0),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(12.0),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.white),
            SizedBox(width: 1.0),
            Text(
              text,
              style: TextStyle(
                color: Colors.white,
                fontSize: 8.0,
              ),
            ),
          ],
        ),
        IconButton(
          icon: Icon(Icons.chevron_right, size: 30),
          color: Colors.white,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => destinationPage),
            );
          },
        ),
      ],
    ),
  );
}

class homePage extends StatefulWidget {
  const homePage({super.key, required this.title});
  final String title;

  @override
  State<homePage> createState() => _homePageState();
}

class _homePageState extends State<homePage> {
  int _selectedIndex = 0;

  // Function to determine the body content based on the selected index
  Widget _getBody() {
    switch (_selectedIndex) {
    case 0:
          return Center(
          child: Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
          children: <Widget>[
          Row(
          children: [
          Expanded(
            child: ClipRRect(
            borderRadius: BorderRadius.circular(12.0),
            child: Image.asset(
            "assets/Mall of the Emirates.jpg",
            fit: BoxFit.cover,
            width: 400,
            height: 200,
            ),
            ),
          )
          ],
          ),
          const SizedBox(height: 25),
          Row(
          children: [
          Expanded(
          child: _buildButton(context, 'Macbook',
          Icons.laptop_mac_rounded, Colors.deepPurple, "appelStore"),
          ),
          const SizedBox(width: 16.0),
          Expanded(
          child: _buildButton(context, 'PraMed machine',
          Icons.medical_information_rounded, Colors.lightBlue[300]!, "paramedical"),
          ),
          ],
          ),
          const SizedBox(height: 16.0),
          Row(
          children: [
          Expanded(
          child: _buildButton(context, 'Cam equipement',
          Icons.camera, Colors.pinkAccent[700]!, "camera"),
          ),
          const SizedBox(width: 16.0),
          Expanded(
          child: _buildButton(context, 'Fitness instruments',
          Icons.fitness_center_outlined, Colors.blue[800]!, "fitness"),
          ),
          ],
          ),
          ],
          ),
          ),
          );
    case 1:
        return const CartPage(); // Use the imported CartPage widget
    case 2:
        return const ProfilePage(); // Use the imported ProfilePage widget
    default:
      return const Scaffold(
        body: Center(
          child: Text(
            'Default page',
            style: TextStyle(fontSize: 20),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded),
          onPressed: () {
            print(
                'It should display settings ');
          },
        ),
        title: Center(
          child: Shimmer.fromColors(
            baseColor: Colors.purple,
            highlightColor: Colors.red,
            child: const Text(
              "MCFP store app",
              style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold), // Added style
            ),
          ),
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            color: Colors.black,
            iconSize: 30,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DashboardScreen(),
                ),
              );
            },
          ),
        ],
      ),
      //In the beginning, getBody() finds the selected index by default 0, the corespond body is the Home page body.
      body: _getBody(),
      bottomNavigationBar:
      NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedIndex: _selectedIndex,
        //destinations=options
        destinations: const [
             NavigationDestination(
             //non selected icon(light)
             //IconlyLight: flutter package, contains icons, works with Icon widget.
             icon: Icon(IconlyLight.home),
             //appears when the option is pressed
             selectedIcon: Icon(IconlyBold.home),
             label: "Home",
             ),

             NavigationDestination(
                 icon: Icon(IconlyLight.bag2),
                 selectedIcon: Icon(IconlyBold.bag2),
                 label: "cart",
             ),

             NavigationDestination(
                 icon: Icon(IconlyLight.profile),
                 selectedIcon: Icon(IconlyBold.profile),
                 label: "profile",
             ),
        ],
      ),
    );
  }
}


//create product class, with product informations, and initial products list:
class Product {
  final String name;
  final String description;
  final double price;
  final List<String> color;
  final String image;
  int rating;
  final int stockQnt;
  Product(this.name, this.description, this.price,this.color,
      this.image,this.rating,this.stockQnt);
}

//Appel store product list:
class AppelStorePage extends StatefulWidget {
  @override
  State<AppelStorePage> createState() => _AppelStorePageState();
}

class _AppelStorePageState extends State<AppelStorePage> {
  late TextEditingController searchTextController;

  @override
  void initState() {
    searchTextController= TextEditingController();
    super.initState();
  }

  final List<Product> Macbookproducts = [
    Product("Macbook Pro",
        "Macbook Pro M1 Max 16inch 64/1T", 2000.7,["Space grey","Black"],
        "assets/macbookGrey.jpg",0,3
    ),
    Product("Macbook Air",
        "Macbook Air 2022 M2 8/256", 1050.7,["Blue midnight","Grey"],
        "assets/macbookGold.jpg",0,5
    ),
    Product("Macbook Air",
        "Macbook Air M1 13.3 2020 8/256", 1150.0,["Gold Rose","Silver"],
        "assets/macbookBlue.jpg",0,5
    ),
  ];

  final List<Product> Ipadproducts = [
    Product("Ipad Pro",
        "Ipad Pro M1 5eme gen 128 90%", 13.8,["Space grey","Pink","Yallow"],
        "assets/ipadSilver.jpg",0,5
    ),
    Product("Ipad Pro",
        "Ipad Pro M1 5eme gen 2021 128 100%", 12.5,["Dark grey"],
        "assets/ipadGrey.jpg",0,5
    ),
    Product("Ipad Pro",
        "Ipad Pro M2 6eme gen 2022 2T 87%", 23.5,["Silver","Gold Rose"],
        "assets/ipadDarkGrey.jpg",0,5
    ),
  ];

  final List<Product> Imacproducts = [
    Product("iMac 2025",
        "iMac 2025 M4 16/256", 47.7,["Pink","Silver"],
        "assets/iMacSilver.jpg",0,5
    ),
    Product("Appel iMac 2021",
        "Appel iMac 2021 M1 8GB/512", 22.0,["Dark Grey","White"],
        "assets/iMacPink.jpg",0,5
    ),
    Product("iMac 2015",
        "iMac 2015 i5 1TB/8GB", 10.7,["Silver"],
        "assets/AppeliMacSilver.jpg",0,5
    ),
  ];

  @override
  Widget build(BuildContext context) {
    Size size= MediaQuery.of(context).size;
    return GestureDetector(
      onTap: (){
        //Used to close keyboard when tapping outside an inputfield.
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
            leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () {
              Navigator.pop(context);
            },
            ),
            title: Center(
              child: Shimmer.fromColors(
                baseColor: Colors.purple,
                highlightColor: Colors.red,
                child: const Text(
                  "MCFP store app",
                  style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold), // Added style
                ),
              ),
            ),
            actions: const <Widget>[
              Icon(
                Icons.shopping_cart,
                color: Colors.black,
                size: 30,
              ),
            ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              //left-align widgets in the column
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: searchTextController,
                  decoration: InputDecoration(
                    //fill the background with a color.
                    filled: true,
                    contentPadding: EdgeInsets.all(10),
                    //borders when the search bar is inactive.
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.transparent,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    //borders when the search bar is active.
                    focusedBorder: OutlineInputBorder(
                     borderSide: BorderSide(
                       width: 1,
                       color: Colors.purple,
                     ),
                     borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: Icon(
                      IconlyLight.search,
                    ),
                    suffixIcon: IconButton(
                        onPressed: (){
                          setState(() {
                            searchTextController.clear();
                          });
                        },
                        icon: Icon(
                          IconlyLight.closeSquare,
                          color: Colors.red,
                        ),
                    ),
                    hintText: "search laptops, Ipad ..."
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey[150],
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                          "assets/macbookBlue.jpg"),
                      // Replace with shoe image
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '40 % OFF',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                // Handle shop now button press
                              },
                              child: Text('Shop now'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Appel\'s Laptops',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Handle see all button press
                      },
                      child: Text('See All'),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 240,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: Macbookproducts.length,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 150,
                        height: 190,// Fixed width for each item
                        margin: EdgeInsets.symmetric(horizontal: 8),
                        child: ProductWidget(
                          productImage: Macbookproducts[index].image,
                          productTitle: Macbookproducts[index].name,
                          productPrice: Macbookproducts[index].price,
                          description: Macbookproducts[index].description,
                          color: Macbookproducts[index].color,
                          category: "Laptop",
                          rating: 0,
                        ),
                      );
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Appel\'s Ipads',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Handle see all button press
                      },
                      child: Text('See All'),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 240,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: Ipadproducts.length,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 150,
                        height: 190,// Fixed width for each item
                        margin: EdgeInsets.symmetric(horizontal: 8),
                        child: ProductWidget(
                          productImage: Ipadproducts[index].image,
                          productTitle: Ipadproducts[index].name,
                          productPrice: Ipadproducts[index].price,
                          description: Ipadproducts[index].description,
                          color: Ipadproducts[index].color,
                          category: "Ipad",
                          rating: 0,
                        ),
                      );
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Appel\'s iMac',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Handle see all button press
                      },
                      child: Text('See All'),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 240,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: Imacproducts.length,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 150,
                        height: 190,// Fixed width for each item
                        margin: EdgeInsets.symmetric(horizontal: 8),
                        child: ProductWidget(
                          productImage: Imacproducts[index].image,
                          productTitle: Imacproducts[index].name,
                          productPrice: Imacproducts[index].price,
                          description: Imacproducts[index].description,
                          color: Imacproducts[index].color,
                          category: "Imac",
                          rating: 0,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
//paramdedical machines store:
class diagnosticMachinesStore extends StatefulWidget {
  @override
  State<diagnosticMachinesStore> createState() => _diagnosticMachinesStoreState();
}

class _diagnosticMachinesStoreState extends State<diagnosticMachinesStore> {
  late TextEditingController searchController= TextEditingController();
  @override
  void initState() {
    searchController= TextEditingController();
    super.initState();
  }
  final List<Product> BloodProssureProducts = [
    Product("Cazon Monitor",
        "Cazon Monitor for blood prossure monitoring",500.7,["White/Blue"],
        "assets/equipement de diagnostique/cazonBLOOD.jpg",0,3
    ),
    Product("Zacvrate monitor",
        "Zacvrate monitor for blood prossure monitoring using your finger", 250.7,["Blue/White"],
        "assets/equipement de diagnostique/zacVrateBLOOD.jpg",0,5
    ),
  ];

  final List<Product> GlugozeMonitors = [
    Product("carejoy monitor",
        "carejoy monitor kit for glugoze level monitoring",550.7,["White/Black"],
        "assets/equipement de diagnostique/carejoyGLU.jpg",0,3
    ),
    Product("drtrust monitor",
        "drtrust monitor modern kit for glugoze monitoring", 650.7,["Black"],
        "assets/equipement de diagnostique/drTrustGLU.jpg",0,5
    ),
  ];

  final List<Product> ECGMachines = [
    Product("cardiMax ECG",
        "cardiMax ECG description",300.7,["White"],
        "assets/equipement de diagnostique/cardiMaxECG.jpg",0,3
    ),
    Product("Philip ECG",
        "Philip ECG description",650.7,["White"],
        "assets/equipement de diagnostique/philipECG.jpg",0,5
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Center(
          child: Shimmer.fromColors(
            baseColor: Colors.purple,
            highlightColor: Colors.red,
            child: const Text(
              "MCFP store app",
              style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold), // Added style
            ),
          ),
        ),
        actions: const <Widget>[
          Icon(
            Icons.shopping_cart,
            color: Colors.black,
            size: 30,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: searchController,
                decoration: InputDecoration(
                    filled: true,
                    contentPadding: EdgeInsets.all(10),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.transparent,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.purple,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: Icon(
                      IconlyLight.search,
                    ),
                    suffixIcon: IconButton(
                      onPressed: (){
                        setState(() {
                          searchController.clear();
                        });
                      },
                      icon: Icon(
                        IconlyLight.closeSquare,
                        color: Colors.red,
                      ),
                    ),
                    hintText: "search Blood prosure, ..."
                ),
              ),
              SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.grey[150],
                ),
                child: Column(
                  children: [
                    Image.asset(
                        "assets/equipement de diagnostique/bloodProssureMonitor.jpg"),
                    // Replace with shoe image
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '40 % OFF',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              // Handle shop now button press
                            },
                            child: Text('Shop now'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Blood prossure machines',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // Handle see all button press
                    },
                    child: Text('See All'),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 240,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: BloodProssureProducts.length,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 150,
                      height: 190,// Fixed width for each item
                      margin: EdgeInsets.symmetric(horizontal: 8),
                      child: ProductWidget(
                        productImage: BloodProssureProducts[index].image,
                        productTitle: BloodProssureProducts[index].name,
                        productPrice: BloodProssureProducts[index].price,
                        description: BloodProssureProducts[index].description,
                        color: BloodProssureProducts[index].color,
                        category: "Blood Prossure",
                        rating: 0,
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Glugoze Monitors',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // Handle see all button press
                    },
                    child: Text('See All'),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 240,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: GlugozeMonitors.length,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 150,
                      height: 190,// Fixed width for each item
                      margin: EdgeInsets.symmetric(horizontal: 8),
                      child: ProductWidget(
                        productImage: GlugozeMonitors[index].image,
                        productTitle: GlugozeMonitors[index].name,
                        productPrice: GlugozeMonitors[index].price,
                        description: GlugozeMonitors[index].description,
                        color: GlugozeMonitors[index].color,
                        category: "Glugoze Monitors",
                        rating: 0,
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'ECG machine',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // Handle see all button press
                    },
                    child: Text('See All'),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 240,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: ECGMachines.length,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 150,
                      height: 190,// Fixed width for each item
                      margin: EdgeInsets.symmetric(horizontal: 8),
                      child: ProductWidget(
                        productImage: ECGMachines[index].image,
                        productTitle: ECGMachines[index].name,
                        productPrice: ECGMachines[index].price,
                        description: ECGMachines[index].description,
                        color: ECGMachines[index].color,
                        category: "ECG Machines",
                        rating: 0,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
