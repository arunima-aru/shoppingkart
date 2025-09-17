import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shopping_cart/constants/color.dart';
import 'package:shopping_cart/view/home/home_view.dart';
import 'package:shopping_cart/view/order/order_view.dart';

class LandingView extends ConsumerStatefulWidget {
  const LandingView({super.key});

  @override
  ConsumerState<LandingView> createState() => _LandingViewState();

  static DateTime? _lastBackPress;
}

class _LandingViewState extends ConsumerState<LandingView> {
  int _selectedIndex = 0;

   static const List<String> _bottomIcons = ['home', 'profile', 'cart'];



 final List<Widget> _pages = [
    const HomeView(),
    OrderView(),
    Center(child: Text('Cart')),
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        final shouldPop = await _onWillPop(context);
        if (shouldPop) SystemNavigator.pop();
      },
      child: Scaffold(
       backgroundColor: Colors.white,
        body: _pages[_selectedIndex],
        bottomNavigationBar: Material(
          elevation: 0,
          child: Container(
            height: 80,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20)
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 2
                )
              ]
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(_bottomIcons.length, (index){
                final icon = _bottomIcons[index];
                final isSelected = _selectedIndex == index;
                String iconData;
                String label;
                 switch (icon) {
          case 'home':
            iconData = "assets/images/home.svg";
            label = 'Home';
            break;
          case 'cart':
            iconData = "assets/images/ic_cart.svg";
            label = 'Profile';
            break;
          case 'profile':
            iconData = "assets/images/ic_profile.svg";
            label = 'Cart';
            break;
          default:
            iconData = "assets/images/home.svg";
            label = 'Unknown';
                }
                return GestureDetector(
          onTap: (){
            setState(() {
              _selectedIndex = index;
            });
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
          
            children: [
                SvgPicture.asset(iconData,colorFilter: ColorFilter.mode(
                                      isSelected
                                          ? Colors.black
                                          : greyColor, // or any color logic
                                      BlendMode.srcIn,
                                    ), ),
                const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: isSelected ? Colors.black : Colors.grey,
                ),
              ),
          
            ],
          ),
                );
          
              }),
            ),
          ),
        )
      ),
    );
  }

  Future<bool> _onWillPop(BuildContext context) async {
    DateTime now = DateTime.now();
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    if (LandingView._lastBackPress == null ||
        now.difference(LandingView._lastBackPress!) >
            const Duration(seconds: 1)) {
      _lastBackPress = now;
      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: const Text('Double tap back button to exit'),
          duration: const Duration(seconds: 1),
          backgroundColor: Colors.blue,
        ),
      );
      return false;
    }
    return true;
  }

  static DateTime? _lastBackPress;
}
