import 'package:flutter/material.dart';
import 'package:register_user/user/models/address.dart';
import 'package:register_user/user/models/user.dart';
import 'package:register_user/user/services/address_service.dart';
import 'package:register_user/user/services/user_service.dart';
import 'package:register_user/user/tools.dart';

class UserDetailPage extends StatefulWidget {
  final String id;

  const UserDetailPage({super.key, required this.id});
  @override
  State<StatefulWidget> createState() => _UserDetailPage();
}

class _UserDetailPage extends State<UserDetailPage> {
  User? _user;
  List<Address>? _addresses;

  Future<void> getData() async {
    User? user = await UserService().getById(widget.id);
    List<Address> addresses = await AddressService().getByIds(user!.addresses);

    setState(() {
      _user = user;
      _addresses = addresses;
    });
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _user == null
          ? const Center(child: CircularProgressIndicator())
          : CustomScrollView(
              slivers: <Widget>[
                SliverAppBar(
                  pinned: true,
                  expandedHeight: 250.0,
                  flexibleSpace: FlexibleSpaceBar(
                    title: Text('${_user!.name} ${_user!.lastname}'),
                    background: Image.network(
                      getImages(_user!.birthdate.month),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SliverList(
                  delegate: SliverChildListDelegate(<Widget>[
                    Text(dateToSting(_user!.birthdate)),
                    ..._addresses!.map(
                      (Address address) => Text(address.country),
                    ),
                  ]),
                ),
              ],
            ),
    );
  }
}
