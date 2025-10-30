import 'package:flutter/material.dart';

import 'package:register_user/routes/app_pages.dart';
import 'package:register_user/routes/app_routes.dart';
import 'package:register_user/user/models/address.dart';
import 'package:register_user/user/models/user.dart';
import 'package:register_user/user/services/address_service.dart';
import 'package:register_user/user/services/user_service.dart';
import 'package:register_user/user/ui/button/icon_button.dart';
import 'package:register_user/user/ui/form/address.dart';
import 'package:register_user/user/ui/form/location.dart';
import 'package:register_user/user/ui/form/user.dart';
import 'package:register_user/user/ui/scaffold.dart';
import 'package:register_user/user/ui/section.dart';

class SignupUserPage extends StatefulWidget {
  const SignupUserPage({super.key});

  @override
  State<StatefulWidget> createState() => _SignupPage();
}

class _SignupPage extends State<SignupUserPage> {
  final PageController _pageController = PageController();
  User? _user;
  late final List<Address> _addresses = <Address>[];
  late final List<List<String>> _tempsLocation = <List<String>>[];

  void nextSection() => _pageController.nextPage(
    duration: const Duration(milliseconds: 700),
    curve: Curves.easeIn,
  );

  void addAddress() => setState(() {
    _tempsLocation.add(<String>[]);
    _addresses.add(
      Address(country: '', department: '', municipality: '', street: ''),
    );
    nextSection();
  });

  Future<List<String>> saveAddresses() async {
    List<String> addresses = <String>[];
    for (Address address in _addresses) {
      addresses.add(await AddressService().save(address));
    }
    return addresses;
  }

  Future<void> submit() async {
    List<String> addresses = await saveAddresses();
    await UserService().save(
      User(
        name: _user!.name,
        lastname: _user!.lastname,
        birthdate: _user!.birthdate,
        addresses: addresses,
      ),
    );
    GotoPage().page(Routes.success);
  }

  @override
  Widget build(BuildContext context) => MyScaffold(
    title: 'Register users',
    actions: <Widget>[
      MyIconButton(
        icon: Icons.list,
        onPressed: () => GotoPage().page(Routes.users),
      ),
    ],
    body: Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: <Widget>[
          Expanded(
            child: PageView(
              scrollDirection: Axis.vertical,
              controller: _pageController,
              children: <Widget>[
                Section(
                  body: FormUser(
                    data: _user,
                    submit: (User value) => setState(() {
                      addAddress();
                      _user = value;
                      nextSection();
                    }),
                  ),
                ),
                for (int i = 0; i < _addresses.length; i++) ...<Widget>[
                  if (_user != null)
                    Section(
                      body: FormLocation(
                        location: _tempsLocation[i],
                        submit: (List<String> value) => setState(() {
                          _tempsLocation[i] = value;
                          nextSection();
                        }),
                      ),
                    ),
                  if (_tempsLocation[i].length == 3)
                    Section(
                      body: FormAddress(
                        enableButtons: _tempsLocation.isNotEmpty,
                        location: _tempsLocation[i],
                        submit: (Address value) {
                          _addresses[i] = value;
                          submit();
                        },
                        newAddress: (Address vaLue) {
                          _addresses[i] = vaLue;
                          addAddress();
                        },
                      ),
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
