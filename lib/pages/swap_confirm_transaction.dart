import 'dart:typed_data';

import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar_with_share.dart';
import 'package:ui_clone/providers/swap_provider.dart';
import 'package:ui_clone/widgets/home_section.dart';

class SwapConfirmTransaction extends ConsumerStatefulWidget {
  const SwapConfirmTransaction({super.key});

  @override
  ConsumerState<SwapConfirmTransaction> createState() =>
      _SwapConfirmTransactionState();
}

class _SwapConfirmTransactionState
    extends ConsumerState<SwapConfirmTransaction> {
  final ScreenshotController screenshotController = ScreenshotController();

  void _screenshotShare() async {
    try {
      Uint8List? image = await screenshotController.capture();
      print("\n\n Screenshot captured\n\n");

      if (image != null) {
        try {
          XFile xFileImage = XFile.fromData(image, name: "file.png");
          await Share.shareXFiles([xFileImage]);
          print("\n\n Screenshot shared\n\n");
        } catch (shareError) {
          print("\n\n Error sharing screenshot: $shareError\n\n");
        }
      }
    } catch (captureError) {
      print("\n\n Error capturing screenshot: $captureError\n\n");
    }
    print("\n\n Capture process completed\n\n");
  }

  @override
  Widget build(BuildContext context) {
    final fromAmount = ref.watch(fromAmountProvider);
    final fromSymbol = ref.watch(fromSymbolProvider);
    final toSymbol = ref.watch(toSymbolProvider);
    final toAmount = ref.watch(resultProvider);
    final exchangeRate = ref.watch(exchangeRateProvider);

    return Scaffold(
      appBar: CustomAppBarWithShare(
        trailingIcon: "assets/icons/share.png",
        text: "Confirm Transaction",
        color: Colors.transparent,
        onTap: _screenshotShare,
      ),
      body: HomeSection(
        child: Column(
          children: [
            SizedBox(height: 36.px),
            Screenshot(
              controller: screenshotController,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 15),
                      child: Text(
                        "Transaction Successful",
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "$fromSymbol$fromAmount to $toSymbol$toAmount",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    SizedBox(height: 25),
                    HomeSection(
                      child: Divider(
                        color: Color.fromRGBO(225, 225, 225, 1),
                        thickness: 0.5.px,
                      ),
                    ),
                    HomeSection(
                      child: Column(
                        children: [
                          CustomRow(
                            label: "You Convert",
                            value: "$fromSymbol$fromAmount",
                          ),
                          SizedBox(height: 20),
                          CustomRow(
                            label: "Exchange Rate",
                            value: "$fromSymbol$exchangeRate = ${toSymbol}1",
                          ),
                          SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 15.0),
                            child: DottedLine(
                              dashColor: Color.fromRGBO(225, 225, 225, 1),
                            ),
                          ),
                          CustomRow(
                            label: "You Receive",
                            value: "$toSymbol$toAmount",
                          ),
                          SizedBox(
                            height: 15,
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 44),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: BlackTextButton(
                    text: "Convert",
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return CupertinoAlertDialog(
                            title: Center(
                              child: Text(
                                'Successful',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                            content: Text(
                              'You converted $fromSymbol$fromAmount to $toSymbol$toAmount',
                              textAlign: TextAlign.center,
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context)
                                      .pushReplacementNamed('/home');
                                },
                                child: const Text(
                                  'OK',
                                  style: TextStyle(
                                      color: Colors.blue,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomRow extends StatelessWidget {
  final String label;
  final String value;

  const CustomRow({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
