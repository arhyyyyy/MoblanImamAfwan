
// import 'package:flutter/material.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("ArhyShop"),
//         automaticallyImplyLeading: false,
//         actions: [
//           Row(
//             children: [
//               Icon(Icons.notifications),
//               SizedBox(width: 10),
//               Icon(Icons.shopping_cart)
//             ],
//           )
//         ],
//       ),
//       body: Column(
//         children: [
//           // Search bar
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: TextField(
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(40),
//                 ),
//                 prefixIcon: Icon(Icons.search),
//                 hintText: 'Search',
//               ),
//             ),
//           ),

//           // Banner diskon
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               children: [
//                 SizedBox(
//                   width: MediaQuery.of(context).size.width,
//                   height: 180,
//                   child: Padding(
//                     padding: const EdgeInsets.all(5.0),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.blue, // warna background
//                         borderRadius: BorderRadius.circular(15),
//                       ),
//                       padding: EdgeInsets.all(16),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           // Bagian teks
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Text(
//                                 "Get Special Discount",
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 16,
//                                 ),
//                               ),
//                               SizedBox(height: 8),
//                               Text(
//                                 "20%",
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 32,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               SizedBox(height: 8),
//                               Text(
//                                 "On your first order",
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Image.asset("assets/images/logo.png"),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }