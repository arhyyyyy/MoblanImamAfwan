import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> promoList = [
    {
      "title": "Potongan sebesar",
      "discount": "20%",
      "desc": "Syarat dan ketentuan berlaku",
      "image": "assets/images/laptop.png",
    },
    {
      "title": "Promo Untuk Orang Ganteng",
      "discount": "30%",
      "desc": "Tidak Ganteng Tidak Dapat",
      "image": "assets/images/laptop.png",
    },
    {
      "title": "Promo Untuk Orang Rajin",
      "discount": "50%",
      "desc": "Yang Rajin Rajin aja",
      "image": "assets/images/logo.png",
    },
    {
      "title": "Promo Untuk Orang Rajin",
      "discount": "50%",
      "desc": "Yang Rajin Rajin aja",
      "image": "assets/images/logo.png",
    },
    {
      "title": "Promo Untuk Orang Rajin",
      "discount": "50%",
      "desc": "Yang Rajin Rajin aja",
      "image": "assets/images/logo.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text("ArhyShop", style: TextStyle(fontWeight: FontWeight.bold)),
        automaticallyImplyLeading: false,
        actions: [
          Row(
            children: [
              Icon(Icons.notifications_none_outlined),
              SizedBox(width: 10),
              Icon(Icons.shopping_cart),
              SizedBox(width: 10),
            ],
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(7.0),
            child: TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(40)),
                prefixIcon: Icon(Icons.search),
                hintText: 'Search',
              ),
            ),
          ),
          SizedBox(
            height: 180,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(15),
              ),
              padding: EdgeInsets.all(16), 
              child: Column(
                children: [
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: promoList.length,
                      onPageChanged: (index) {
                        setState(() {
                          _currentPage = index;
                        });
                      },
                      itemBuilder: (context, index) {
                        final promo = promoList[index];
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  promo["title"]!,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  promo["discount"]!,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 40,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  promo["desc"]!,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Image.asset(
                                promo["image"]!,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      promoList.length,
                      (index) => AnimatedContainer(
                        duration: Duration(milliseconds: 300),
                        margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                        width: _currentPage == index ? 10 : 5,
                        height: 5,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? Colors.white
                              : Colors.white54,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
