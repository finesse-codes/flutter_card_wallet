import 'package:flutter/material.dart';
import 'package:koko_cards/utils/my_card.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // page controller (in state)
  final _controller = PageController();
  List cards = [
    MyCard(
      balance: 5261.20,
      cardNumber: 5432,
      expiryMonth: 10,
      expiryYear: 26,
      color: Colors.blue.shade400,
    ),
    MyCard(
      balance: 521.20,
      cardNumber: 5832,
      expiryMonth: 10,
      expiryYear: 26,
      color: Colors.orange.shade400,
    ),
    MyCard(
      balance: 111.20,
      cardNumber: 5422,
      expiryMonth: 10,
      expiryYear: 26,
      color: Colors.deepPurple.shade400,
    ),
  ];
  @override
  void dispose() {
    _controller.dispose(); // always dispose controllers
    super.dispose();
  }

  // Example add a new random card (use setState to rebuild)
  // this will need to be changed to a dialog where you can enter the details of the new card

  void _addCard() {
    setState(() {
      cards.add(
        MyCard(
          balance: 42.00,
          cardNumber: 9999,
          expiryMonth: 1,
          expiryYear: 30,
          color: Colors.green.shade400,
        ),
      );
    });
    // optionally jump to last page:
    _controller.animateToPage(
      cards.length - 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Column(
          children: [
            // header with add button wired to _addCard
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Text(
                        'My ',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text('Cards', style: TextStyle(fontSize: 28)),
                    ],
                  ),
                  // plus button
                  IconButton(
                    icon: Icon(
                      Icons.add_circle,
                      size: 30,
                      color: Colors.grey[700],
                    ),
                    onPressed: _addCard,
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            //cards
            SizedBox(
              height: 255,
              child: PageView.builder(
                controller: _controller,
                scrollDirection: Axis.horizontal,
                itemCount: cards.length,
                itemBuilder: (context, index) {
                  return cards[index]; // each card widget
                },
              ),
            ),
            SmoothPageIndicator(
              controller: _controller,
              count: cards.length,
              effect: SlideEffect(
                spacing: 8.0,
                radius: 2.0,
                dotWidth: 8.0,
                dotHeight: 8.0,
                dotColor: Colors.grey.shade400,
                activeDotColor: Colors.deepPurple.shade100,
              ),
            ),
          ],
        ),
      ),

      // cards

      // 3 buttons - send + pay + bills

      // column --> stats + transactions
    );
  }
}
