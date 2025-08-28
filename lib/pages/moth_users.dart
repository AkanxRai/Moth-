import 'package:flutter/material.dart';
import 'package:ui_clone/models/contact_list_tile.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/widgets/custom_bottom_nav_bar.dart';
import 'package:ui_clone/widgets/home_section.dart';

class MothUsers extends StatefulWidget {
  const MothUsers({super.key});

  @override
  _MothUsersState createState() => _MothUsersState();
}

class _MothUsersState extends State<MothUsers> {
  final List<User> users = [
    User('Amara Ayana', '@AmaraAyana', 'A'),
    User('Bob', '@bob', 'B'),
    User('Charlie', '@charlie', 'C'),
    User('David', '@david', 'D'),
    User('Eve', '@eve', 'E'),
    User('Frank', '@frank', 'F'),
    User('Grace', '@grace', 'G'),
    User('Hank', '@hank', 'H'),
    User('Ivy', '@ivy', 'I'),
    User('Jack', '@jack', 'J'),
  ];

  List<User> searchResults = [];

  final List<Color> colors = [
    Color.fromRGBO(238, 221, 252, 1),
    Color.fromRGBO(242, 240, 224, 1),
    Color.fromRGBO(193, 232, 235, 1),
  ];

  @override
  void initState() {
    super.initState();
    searchResults = users;
  }

  void updateSearchResults(String query) {
    setState(() {
      searchResults = users
          .where((user) =>
              user.name.toLowerCase().contains(query.toLowerCase()) ||
              user.tag.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomBottomNavBar(currentPage: 4),
      appBar: CustomAppBar(text: "Send Money", color: Colors.white),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 1),
          SearchAnchor.bar(
            barBackgroundColor: WidgetStatePropertyAll(Colors.white),
            barShape: WidgetStatePropertyAll(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            barElevation: WidgetStatePropertyAll(0.0),
            barHintText: 'Search by Name or @MothTag',
            suggestionsBuilder:
                (BuildContext context, SearchController controller) {
              updateSearchResults(controller.text);
              return searchResults.map((user) {
                return ListTile(
                  leading: CircleAvatar(
                    child: Text(user.profile),
                  ),
                  title: Text(user.name),
                  subtitle: Text(user.tag),
                  onTap: () {
                    controller.closeView(user.name);
                  },
                );
              }).toList();
            },
          ),
          HomeSection(
            child: Padding(
              padding: const EdgeInsets.only(top: 23, bottom: 13),
              child: Text(
                "Contacts",
              ),
            ),
          ),
          Expanded(
            child: HomeSection(
              child: ListView.builder(
                itemCount: searchResults.length,
                itemBuilder: (context, index) {
                  final user = searchResults[index];
                  final color = colors[index % colors.length];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/user_send_money');
                      },
                      child: ContactListTile(
                        profile: Text(user.profile),
                        title: user.name,
                        subtitle: user.tag,
                        trailingText: "",
                        color: color,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class User {
  final String name;
  final String tag;
  final String profile;

  User(this.name, this.tag, this.profile);
}
