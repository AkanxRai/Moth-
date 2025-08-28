import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/country_bottom_sheet_menu.dart';
import 'package:ui_clone/models/custom_cupertino_alert_dialog.dart';
import 'package:ui_clone/models/instruction_box.dart';
import 'package:ui_clone/widgets/custom_form_container.dart';
import 'package:ui_clone/widgets/home_section.dart';
import 'package:ui_clone/providers/user_provider.dart';
import 'package:ui_clone/models/currency_options.dart';

class CreateAccount extends ConsumerStatefulWidget {
  static route() => MaterialPageRoute(
        builder: (context) => const CreateAccount(),
      );
  const CreateAccount({super.key});

  @override
  ConsumerState<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends ConsumerState<CreateAccount> {
  bool _isChecked = false;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // Default selection: Nigerian Naira.
    selectedCurrency = currencySelectionOptions.firstWhere(
      (option) => option.currencyCode == 'NGN',
      orElse: () => currencySelectionOptions.first,
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    phoneNumberController.dispose();
    super.dispose();
  }

  Future<bool> isEmailRegisteredInFirestore(String email) async {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('users')
        .where('email', isEqualTo: email)
        .limit(1)
        .get();
    return querySnapshot.docs.isNotEmpty;
  }

  Future<void> createUserWithEmailAndPassword() async {
    try {
      final userCredentials = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
              email: emailController.text.trim(),
              password: passwordController.text.trim());
      print(userCredentials);
      await ref.read(userProvider.notifier).uploadUser(
            userCredentials.user!.uid,
            emailController.text.trim(),
            firstNameController.text.trim(),
            lastNameController.text.trim(),
            phoneNumberController.text.trim(),
          );
    } on FirebaseAuthException catch (e) {
      print('FirebaseAuthException: ${e.message}');
      rethrow;
    } catch (e) {
      print('Error creating user with email and password: $e');
      rethrow;
    }
  }

  void _showLoadingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );
  }

  void _showAlertDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (_) => CustomCupertinoAlertDialog(
        title: title,
        content: content,
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Future<void> _handleSignup() async {
    final pattern = r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#\$&*~]).{8,}$';
    final regExp = RegExp(pattern);
    final password = passwordController.text;

    if (!regExp.hasMatch(password)) {
      _showAlertDialog(
        "Choose another Password",
        "The password doesn't meet the requirements",
      );
      return;
    }
    if (!_isChecked) {
      _showAlertDialog(
        "Check the Above box",
        "Read the Terms of Service and Privacy Policy",
      );
      return;
    }

    final email = emailController.text.trim();

    if (await isEmailRegisteredInFirestore(email)) {
      _showAlertDialog(
        "Email Already Registered",
        "This email is already in use. Please sign in or use a different email address.",
      );
      return;
    }
    final emailPattern = r'^[^@]+@[^@]+\.[^@]+$';
    final emailRegExp = RegExp(emailPattern);

    if (!emailRegExp.hasMatch(email)) {
      _showAlertDialog(
        "Invalid Email",
        "The email address is not valid. Please enter a valid email address.",
      );
      return;
    }

    _showLoadingDialog();
    try {
      await createUserWithEmailAndPassword();
      Navigator.pop(context); // Dismiss loading dialog

      if (FirebaseAuth.instance.currentUser != null) {
        Navigator.pushNamed(context, '/verify_email');
      }
    } catch (e) {
      Navigator.pop(context); // Dismiss loading dialog on error
      _showAlertDialog("Error", e.toString());
    }
  }

  // Use the external currency options.
  late CurrencyOption selectedCurrency;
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
                color: Color.fromRGBO(238, 221, 252, 1),
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            SizedBox(width: 7),
            Container(
              width: 49,
              height: 5,
              decoration: BoxDecoration(
                color: Color.fromRGBO(238, 221, 252, 1),
                borderRadius: BorderRadius.circular(25),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        actions: [Padding(padding: EdgeInsets.all(30))],
      ),
      body: SingleChildScrollView(
        child: HomeSection(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                Text(
                  "Let’s get started",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 24,
                      ),
                ),
                SizedBox(height: 20),
                CustomFormContainer(
                  labelText: "First Name",
                  hintText: "Enter first name",
                  controller: firstNameController,
                ),
                CustomFormContainer(
                  labelText: "Middle Name (Optional)",
                  hintText: "Enter middle name",
                ),
                CustomFormContainer(
                  labelText: "Last name",
                  hintText: "Enter last name",
                  controller: lastNameController,
                ),
                Text(
                  "Phone Number",
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w500),
                ),
                TextField(
                  keyboardType: TextInputType.phone,
                  controller: phoneNumberController,
                  decoration: InputDecoration(
                    hintStyle: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: Color.fromRGBO(108, 108, 112, 1)),
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 13),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            selectedCurrency.flagPath,
                            width: 24,
                            height: 24,
                          ),
                          SizedBox(width: 8),
                          Text(
                            selectedCurrency.currencyCode,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          SizedBox(
                            height: 15,
                            child: VerticalDivider(
                              thickness: 1,
                              color: Color.fromARGB(255, 225, 225, 225),
                            ),
                          ),
                        ],
                      ),
                    ),
                    hintText: "+234 00 0000 0000",
                    suffixIcon: GestureDetector(
                      onTap: _openCurrencySelector,
                      child: Icon(Icons.keyboard_arrow_down_rounded),
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 225, 225, 225),
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 225, 225, 225),
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Theme.of(context).primaryColor,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                CustomFormContainer(
                  labelText: "Email",
                  hintText: "Enter your Email",
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Password",
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 8),
                    TextFormField(
                      onChanged: (value) {
                        setState(() {});
                      },
                      controller: passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Enter Password",
                        hintStyle: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: Color.fromRGBO(108, 108, 112, 1)),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 225, 225, 225),
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 225, 225, 225),
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                ),
                SizedBox(height: 20),
                Text("At least:"),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InstructionBox(
                      text: "8 Character",
                      done: passwordController.text.length >= 8 ? true : false,
                    ),
                    // SizedBox(width: 7),
                    InstructionBox(
                      text: "An uppercase letter",
                      done: passwordController.text.contains(RegExp(r'[A-Z]'))
                          ? true
                          : false,
                    ),
                    // SizedBox(width: 7),
                    InstructionBox(
                      text: "A lowercase letter",
                      done: passwordController.text.contains(RegExp(r'[a-z]'))
                          ? true
                          : false,
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    SizedBox(width: 8),
                    InstructionBox(
                      text: "A special character",
                      done: passwordController.text
                              .contains(RegExp(r'[!@#\$&*~]'))
                          ? true
                          : false,
                    ),
                    SizedBox(width: 7),
                    InstructionBox(
                      text: "A number",
                      done: passwordController.text.contains(RegExp(r'[0-9]'))
                          ? true
                          : false,
                    ),
                  ],
                ),
                SizedBox(height: 61),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isChecked = !_isChecked;
                    });
                    print("CHECKED!!! to $_isChecked");
                  },
                  child: Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: _isChecked ? Colors.blue : Colors.grey,
                        ),
                        child: Icon(
                          Icons.check,
                          size: 20,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 8),
                      RichText(
                        text: TextSpan(
                          text: 'I agree to the ',
                          style: Theme.of(context).textTheme.bodySmall,
                          children: [
                            TextSpan(
                              text: 'Terms of Service',
                              style: TextStyle(color: Colors.blue),
                            ),
                            TextSpan(
                              text: ' and ',
                            ),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: TextStyle(color: Colors.blue),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 39),
                BlackTextButton(
                  text: "Next",
                  onPressed: _handleSignup,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have an account?"),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/sign_in');
                      },
                      child: Text(
                        "Log in",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 34),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
