import 'package:flutter/material.dart';

class cartpage extends StatefulWidget {
  const cartpage({super.key});

  @override
  State<cartpage> createState() => _cartpageState();
}

class _cartpageState extends State<cartpage> {
  int quantity = 1;
  bool isTikka1Selected = false;
  bool isTikka2Selected = false;

  final double basePrice = 41.99;
  final double tikka1Price = 10.0;
  final double tikka2Price = 15.0;

  void increment() {
    setState(() {
      quantity++;
    });

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          height: 200,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: const Center(
            child: Text(
              'Item added to cart!',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        );
      },
    );
  }

  void decrement() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });
    }
  }

  double calculateTotalPrice() {
    double total = basePrice;

    if (isTikka1Selected) total += tikka1Price;
    if (isTikka2Selected) total += tikka2Price;

    return total * quantity;
  }

  @override
  Widget build(BuildContext context) {
    double totalPrice = calculateTotalPrice();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(
                    "assets/images/144.jpeg",
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      "Japanese Tikka",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 1,
                      height: 24,
                      color: Colors.black26,
                    ),
                    const SizedBox(width: 10),
                    const Icon(
                      Icons.favorite_border,
                      color: Colors.red,
                      size: 24,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  "order now",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 20),

                // Quantity Selector
                Row(
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey,
                      ),
                      child: IconButton(
                        iconSize: 16,
                        onPressed: decrement,
                        icon: const Icon(Icons.remove),
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      "$quantity",
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.green,
                      ),
                      child: IconButton(
                        iconSize: 16,
                        onPressed: increment,
                        icon: const Icon(Icons.add),
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Text(
                      "₹${(basePrice * quantity).toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const Text(
                  "Source",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 20),

                // Tikka 1
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Checkbox(
                          value: isTikka1Selected,
                          onChanged: (value) {
                            setState(() {
                              isTikka1Selected = value ?? false;
                            });
                          },
                        ),
                        const Text(
                          "Tikka",
                          style: TextStyle(fontSize: 15),
                        ),
                      ],
                    ),
                    const Text(
                      "₹10.00",
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),

                // Tikka 2
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Checkbox(
                          value: isTikka2Selected,
                          onChanged: (value) {
                            setState(() {
                              isTikka2Selected = value ?? false;
                            });
                          },
                        ),
                        const Text(
                          "Tikka 2",
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                    const Text(
                      "₹15.00",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                const Text(
                  "Add a topping",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 20),

                // Add to Cart Button with Total
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    onPressed: () {
                      // Add to cart logic
                      showModalBottomSheet(
                        context: context,
                        builder: (_) => Container(
                          height: 150,
                          padding: const EdgeInsets.all(16),
                          child: Center(
                            child: Text(
                              "Total: ₹${totalPrice.toStringAsFixed(2)} added to cart!",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                    child: Text(
                      "Add to Cart - ₹${totalPrice.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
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
