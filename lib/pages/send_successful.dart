import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/widgets/home_section.dart';

class SendSuccessful extends StatelessWidget {
  const SendSuccessful({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        trailingIcon: "assets/icons/share.png",
        text: "Successful",
        color: Colors.transparent,
      ),
      body: HomeSection(
        child: Column(
          children: [
            SizedBox(height: 36.px),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 15),
                    child: Image.asset("assets/icons/tick.png"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      "Transaction Successful",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  Text(
                    "\$ 500.00",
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
                          label: "Ref Number",
                          value: "59596060504",
                        ),
                        SizedBox(height: 20),
                        CustomRow(
                          label: "Payment Time",
                          value: "30-07-2023, 14:33:90",
                        ),
                        SizedBox(height: 20),
                        CustomRow(
                          label: "Payment Method",
                          value: "Bank Transfer",
                        ),
                        SizedBox(height: 20),
                        CustomRow(
                          label: "Sender Name",
                          value: "Daisy Ngozi",
                        ),
                        SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 15.0),
                          child: DottedLine(
                            dashColor: Color.fromRGBO(225, 225, 225, 1),
                          ),
                        ),
                        CustomRow(
                          label: "Amount",
                          value: "\$500",
                        ),
                        SizedBox(height: 20),
                        CustomRow(
                          label: "Transaction fee",
                          value: "\$10",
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
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 44),
                child: Align(
                    alignment: Alignment.bottomCenter,
                    child: BlackTextButton(
                        text: "Done",
                        onPressed: (){},
                        goBackHome: true,)),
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
