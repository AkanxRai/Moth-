import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignupBottoms extends ConsumerStatefulWidget {
  final List<String> items;
  final String hintText;
  final String heading;
  const SignupBottoms(
      {super.key,
      required this.items,
      required this.hintText,
      required this.heading});

  @override
  ConsumerState<SignupBottoms> createState() => _SignupBottomsState();
}

class _SignupBottomsState extends ConsumerState<SignupBottoms> {
  String? selectedOption;

  void _modalBottomSheetMenu() {
    showModalBottomSheet(
      showDragHandle: true,
      enableDrag: true,
      backgroundColor: Colors.white,
      context: context,
      builder: (builder) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.6,
          width: double.infinity,
          child: Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.0),
                topRight: Radius.circular(10.0),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 16.5, right: 15.5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.heading,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 40),
                  Expanded(
                    child: ListView.builder(
                      itemCount: widget.items.length,
                      itemBuilder: (BuildContext context, int index) {
                        return _buildTile(context, widget.items[index]);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTile(BuildContext context, String option) {
    final bool isSelected = selectedOption == option;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        trailing: isSelected
            ? Image.asset(
                "assets/icons/lavender_tick.png",
                width: 23,
                height: 23,
              )
            : null,
        selected: isSelected,
        selectedTileColor: Colors.amber.shade50,
        title: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Text(
            option,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        shape: RoundedRectangleBorder(
          side: const BorderSide(
            width: 0.5,
            color: Color.fromRGBO(225, 225, 225, 1),
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        onTap: () {
          setState(() {
            selectedOption = option;
          });
          Navigator.of(context).pop();
        },
      ),
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return GestureDetector(
      onTap: () {
        _modalBottomSheetMenu();
      },
      child: ListTile(
        leading: selectedOption == null
            ? Text(
                widget.hintText,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: Color.fromRGBO(108, 108, 112, 1)),
              )
            : Text(
                selectedOption.toString(),
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: Color.fromRGBO(15, 23, 42, 1)),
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
    );
  }
}
