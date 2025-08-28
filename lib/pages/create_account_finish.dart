import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/instruction_box.dart';
import 'package:ui_clone/pages/home_page.dart';
import 'package:ui_clone/providers/flag_provider.dart';
import 'package:ui_clone/widgets/custom_form_container.dart';
import 'package:ui_clone/widgets/home_section.dart';
import 'package:ui_clone/widgets/signup_bottoms.dart';
import 'package:ui_clone/models/country_bottom_sheet_menu.dart';
import 'package:ui_clone/models/currency_options.dart';

class CreateAccountFinish extends StatefulWidget {
  const CreateAccountFinish({super.key});

  @override
  State<CreateAccountFinish> createState() => _CreateAccountFinishState();
}

class _CreateAccountFinishState extends State<CreateAccountFinish> {
  late CurrencyOption selectedCurrency;

  @override
  void initState() {
    super.initState();
    // Default selection: Nigerian Naira.
    selectedCurrency = currencySelectionOptions.firstWhere(
      (option) => option.currencyCode == 'NGN',
      orElse: () => currencySelectionOptions.first,
    );
  }

  void _openCurrencySelector() async {
    // Open the bottom sheet to select a currency.
    CurrencyOption? result = await showModalBottomSheet<CurrencyOption>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CountryBottomSheetMenu(
        title: "Select a Country",
        options: currencySelectionOptions,
      ),
    );
    if (result != null) {
      setState(() {
        selectedCurrency = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back_ios_new_rounded),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 49,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            SizedBox(width: 7),
            Container(
              width: 49,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            SizedBox(width: 7),
            Container(
              width: 49,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(25),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        actions: [
          TextButton(
              onPressed: () {
                Navigator.of(context)
                    .push(MaterialPageRoute(builder: (context) => HomePage()));
              },
              child: Text("Skip",
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontSize: 16)))
        ],
      ),
      body: SingleChildScrollView(
        child: HomeSection(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Text(
                "Finish your account setup",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 24,
                    ),
              ),
              SizedBox(height: 10),
              Text(
                "Complete your account setup to enable you perform transactions on Moth",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 10, color: Color.fromRGBO(108, 108, 112, 1)),
              ),
              SizedBox(height: 20),
              CustomFormContainer(
                labelText: "Home address",
                hintText: "Enter your current home address",
              ),
              Text(
                "Country",
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 8),
              ListTile(
                leading: Text(
                  "Select Country",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: Color.fromRGBO(108, 108, 112, 1)),
                ),
                trailing: Icon(
                  Icons.keyboard_arrow_down_rounded,
                ),
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    color: Color.fromARGB(255, 225, 225, 225),
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Country",
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 8),
              GestureDetector(
                onTap: _openCurrencySelector,
                child: ListTile(
                  title: Row(
                    children: [
                      Image.asset(
                        selectedCurrency.flagPath,
                        height: 24,
                        width: 24,
                      ),
                      SizedBox(width: 8),
                      Text(
                        selectedCurrency.currencyCode,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: Color.fromRGBO(108, 108, 112, 1)),
                      ),
                    ],
                  ),
                  trailing: Icon(
                    Icons.keyboard_arrow_down_rounded,
                  ),
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      color: Color.fromARGB(255, 225, 225, 225),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              SizedBox(height: 10),
              CustomFormContainer(
                labelText: "State",
                hintText: "Enter your state",
              ),
              CustomFormContainer(
                  labelText: "City", hintText: "Enter your city"),
              CustomFormContainer(
                labelText: "Zip Code",
                hintText: "Enter Zip Code",
              ),
              CustomFormContainer(
                labelText: "Upload ID (.pdf, .png, .jpg, .jpeg)",
                hintText: "Select a file to upload",
              ),
              SizedBox(height: 10),
              InstructionBox(
                  text:
                      "Passport, National ID, Driver’s License or Voter’s Card"),
              SizedBox(height: 30),
              CustomFormContainer(
                labelText: "Upload Utility Bill (.pdf, .png, .jpg, .jpeg)",
                hintText: "Select a file to upload",
              ),
              InstructionBox(
                  text:
                      "Kindly provide a utility bil that is within the past 3 months"),
              SizedBox(height: 8),
              InstructionBox(
                text: "Max size for upload is 3MB",
                lavender: false,
              ),
              SizedBox(height: 20),
              CustomFormContainer(
                labelText: "Date of Birth",
                hintText: "Enter the Date",
              ),
              Text(
                "Gender",
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 8),
              SignupBottoms(
                  heading: "Select Gender",
                  items: ["Male", "Female", "Other"],
                  hintText: "Select Gender"),
              SizedBox(height: 20),
              CustomFormContainer(
                  labelText: "Occupation", hintText: "Enter your Occupation"),
              Text(
                "Purpose for signing up on Moth",
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 8),
              SignupBottoms(
                  heading: "Purpose for signing up on Moth",
                  items: [
                    "Receive International Payments",
                    "Receive my salary",
                    "Receive payments for freelancing from my international clients",
                    "Receive money from family and friends"
                  ],
                  hintText: "Select a Purpose"),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 37),
                child: Consumer(
                  builder: (context, ref, child) {
                    return BlackTextButton(
                      text: "Next",
                      onPressed: () {
                        ref.read(completedKYCProvider.notifier).state = true;
                        Navigator.pushNamed(context, '/create_moth_pin');
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
