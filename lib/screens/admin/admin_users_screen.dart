import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/providers/user_provider.dart';
import 'package:mobilnenakit/services/my_app_functions.dart';
import 'package:mobilnenakit/widgets/subtitle_text.dart';
import 'package:mobilnenakit/widgets/title_text.dart';

class AdminUsersScreen extends StatelessWidget {
  static const routeName = '/AdminUsersScreen';
  const AdminUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final users = userProvider.getUsers;
    return Scaffold(
      appBar: AppBar(title: Text("Korisnici (${users.length})")),
      body: ListView.separated(
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];
          return ListTile(
            leading: const Icon(Icons.person_outline, size: 34),
            title: TitlesTextWidget(label: user.userName, fontSize: 15),
            subtitle: SubtitleTextWidget(
              label: "${user.userEmail} (${user.userRole})",
              fontSize: 14,
            ),
            // Admin ne može da obriše admin nalog.
            trailing: user.userRole == "admin"
                ? null
                : IconButton(
                    onPressed: () {
                      MyAppFunctions.showErrorOrWarningDialog(
                        context: context,
                        subtitle: "Obrisati ovog korisnika?",
                        isError: false,
                        fct: () {
                          userProvider.deleteUser(user.userEmail);
                        },
                      );
                    },
                    icon: const Icon(Icons.delete_forever_rounded),
                  ),
          );
        },
        separatorBuilder: (context, index) => const Divider(),
      ),
    );
  }
}
