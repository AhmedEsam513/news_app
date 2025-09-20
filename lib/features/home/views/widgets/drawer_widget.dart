import 'package:flutter/material.dart';
import 'package:news_app/core/utils/navigation/app_routes.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final deviceSize = MediaQuery.of(context).size;
    final themeData = Theme.of(context);

    return Drawer(
      backgroundColor: Colors.white,
      child: Padding(
        padding: EdgeInsetsDirectional.only(bottom: deviceSize.height * 0.07),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            ListTile(
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.changeApiKeyPage);
              },
              leading: Icon(Icons.key_outlined, color: Colors.blueAccent),
              title: Text("API Key"),
              titleTextStyle: themeData.textTheme.titleMedium,
              subtitle: Text("Change API Key"),
              trailing: Icon(
                Icons.arrow_forward_ios_outlined,
                size: 15,
                color: Colors.blueAccent,
              ),
            ),
            Divider(indent: deviceSize.width*0.03, endIndent: deviceSize.width*0.03),
            ListTile(
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.loginPage,
                      (_) => false,
                );
              },
              leading: Icon(Icons.logout_outlined, color: Colors.red),
              title: Text("Logout"),
              titleTextStyle: themeData.textTheme.titleMedium!.copyWith(
                color: Colors.red,
              ),
              trailing: Icon(
                Icons.arrow_forward_ios_outlined,
                size: 15,
                color: Colors.red,
              ),
            ),
            Divider(indent: deviceSize.width*0.03, endIndent: deviceSize.width*0.03),
          ],
        ),
      ),
    );
  }
}
