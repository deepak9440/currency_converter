import 'package:flutter/material.dart';

class CurrencyConverterMaterialPage extends StatefulWidget {
  const CurrencyConverterMaterialPage({super.key});

  @override
  State<CurrencyConverterMaterialPage> createState() =>
      _CurrencyConverterMaterialPageState();
}

class _CurrencyConverterMaterialPageState
    extends State<CurrencyConverterMaterialPage> {
  double results = 0;

  final TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              results.toString(),
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: TextField(
                controller: textEditingController,
                style: TextStyle(fontSize: 20, color: Colors.black),
                decoration: InputDecoration(
                  hintText: 'Enter the amount in pounds',
                  hintStyle: TextStyle(color: Colors.black),
                  prefixIcon: Icon(Icons.currency_pound, size: 30),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(40)),
                  ),
                ),
                keyboardType: TextInputType.number,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: TextButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text('Choose the Currency.'),
                        actions: [
                          TextButton(
                            onPressed: () {
                              setState(() {
                                results =
                                    double.parse(textEditingController.text) *
                                    123.33;
                              });
                              Navigator.of(context).pop();
                            },
                            child: Text(
                              'INR',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                results =
                                    double.parse(textEditingController.text) *
                                    1.35;
                              });
                              Navigator.of(context).pop();
                            },
                            child: Text(
                              'USD',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                results =
                                    double.parse(textEditingController.text) *
                                    211;
                              });
                              Navigator.of(context).pop();
                            },
                            child: Text(
                              'JPY',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                results =
                                    double.parse(textEditingController.text) *
                                    9.29;
                              });
                              Navigator.of(context).pop();
                            },
                            child: Text(
                              'CNY',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                results =
                                    double.parse(textEditingController.text) *
                                    4.96;
                              });
                              Navigator.of(context).pop();
                            },
                            child: Text(
                              'AED',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                style: TextButton.styleFrom(
                  backgroundColor: Colors.grey,
                  foregroundColor: Colors.black87,
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text('CONVERT'),
              ),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: Text('CURRENCY CONVERTER'),
        titleTextStyle: TextStyle(fontWeight: FontWeight.w700, fontSize: 25),
        backgroundColor: Colors.grey,
      ),
      backgroundColor: const Color.fromARGB(255, 205, 195, 195),
    );
  }
}
