import 'package:flutter/cupertino.dart';

class CurrencyConverterCupertinoPage extends StatefulWidget {
  const CurrencyConverterCupertinoPage({super.key});

  @override
  State<CurrencyConverterCupertinoPage> createState() =>
      _CurrencyConverterCupertinoPageState();
}

class _CurrencyConverterCupertinoPageState
    extends State<CurrencyConverterCupertinoPage> {
  double results = 0;
  final TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text('CURRENCY CONVERTER'),
        backgroundColor: CupertinoColors.systemGrey,
      ),
      backgroundColor: CupertinoColors.systemGrey,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              results.toString(),
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: CupertinoTextField(
                controller: textEditingController,
                style: TextStyle(fontSize: 20, color: CupertinoColors.white),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(40)),
                  color: CupertinoColors.black,
                ),
                placeholder: 'Enter the amount in pounds',
                prefix: Icon(
                  CupertinoIcons.money_pound,
                  color: CupertinoColors.systemGrey,
                ),
                keyboardType: TextInputType.number,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: CupertinoButton(
                onPressed: () {
                  setState(() {
                    results = double.parse(textEditingController.text) * 123.33;
                  });
                },

                child: Text('CONVERT'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
