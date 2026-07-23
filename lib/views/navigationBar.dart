import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:digital_manu_admin_panal/views/coupon/coupon.dart';
import 'package:digital_manu_admin_panal/views/qr_code/QR_generator_screen.dart';
import 'package:digital_manu_admin_panal/views/dashboard.dart';
import 'package:digital_manu_admin_panal/views/manu_item_list/manu_item_screen.dart';

import 'package:flutter/material.dart';

import 'banner/bannerScreen.dart';

class Navigationbar extends StatefulWidget {
  const Navigationbar({super.key});

  @override
  State<Navigationbar> createState() => _NavigationbarState();
}

class _NavigationbarState extends State<Navigationbar> {
  final navigationKey = GlobalKey<CurvedNavigationBarState>();

  int index = 2;

  final List<Widget> screens = const [
    BannerScreen(),
    ManuItemScreen(),
    DashboardScreen(),
    CouponPage(),
    QrGeneratorScreen(),
    // ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[
      Padding(
        padding: const EdgeInsets.all(
          8.0,
        ), // Eta circle-ta ke fule thakte (boro korte) help korbe
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.photo, size: 28),
            Text(
              "Banner",
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.assignment, size: 28),
            Text(
              "Menu",
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.home, size: 28),
            Text(
              "Home",
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),

      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            
            Icon(Icons.confirmation_num_outlined, size: 28),
            Text(
              "Coupon",
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),

      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.qr_code, size: 28),
            Text(
              "QR",
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),

     

    ];

    return Scaffold(
      extendBody: true,
      body: screens[index],

      bottomNavigationBar: CurvedNavigationBar(
        key: navigationKey,
        // color: Colors.green,
        // buttonBackgroundColor: Colors.red,
        backgroundColor: Colors.transparent,
        animationCurve: Curves.easeInOut,
        animationDuration: const Duration(milliseconds: 300),
        height: 60,
        index: index,
        items: items,

        onTap: (newIndex) {
          setState(() {
            index = newIndex;
          });
        },
      ),
    );
  }
}



//black ba any cloros use kora jabe

/*Scaffold(
      // backgroundColor: Colors.blue,

      body: SafeArea(
        child: screens[index],
      ),

      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        child: CurvedNavigationBar(
          key: navigationKey,
          color: Colors.black,
          buttonBackgroundColor: Colors.black,
          backgroundColor: Colors.transparent,
          animationCurve: Curves.easeInOut,
          animationDuration: const Duration(milliseconds: 300),
          height: 60,
          index: index,
          items: items,

          onTap: (newIndex) {
            setState(() {
              index = newIndex;
            });
          },
        ),
      ),
    );*/