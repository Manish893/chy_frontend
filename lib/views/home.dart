import 'package:chya_shop/provider/home_provider.dart';
import 'package:chya_shop/views/login.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

 class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();  
 _loadData();
  }
  void _loadData() async {
  final provider = Provider.of<HomeProvider>(context, listen: false);
  await provider.loadUserData();
}

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Consumer<HomeProvider>(
          builder: (context, homeProvider, child) {
            if (homeProvider.user == null) {
              return const Center(child: CircularProgressIndicator());
            }

            final user = homeProvider.user!;

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text("Login data, token will be saved for a day"),
                const SizedBox(height: 10),
                Text("ID: ${user['id']}"),
                Text("Name: ${user['name']}"),
                Text("Email: ${user['email']}"),
                Text("Role: ${user['role']}"),
                IconButton(onPressed: ( ){
                  homeProvider.logout();
                       ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Successfully logged out"),
                            backgroundColor: Colors.green,
                            duration: Duration(seconds: 2),
                          ),
                        );
                    Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => Login()),
                          (route) => false,
                        );
                }, icon: Icon(Icons.login_outlined,size: 45,))
              ],
            );
          },
        ),
      ),
    );
  }
}
