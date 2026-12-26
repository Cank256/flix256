import 'package:material_ui/material_ui.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:shared_preferences/shared_preferences.dart';

import './home_page.dart';
import './intro_page.dart';


class StartPage extends StatefulWidget {

  static const routeName = '/intro';

  const StartPage({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {

  Future checkFirstSeen() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    bool seen = (prefs.getBool('seen') ?? false);

    if (seen) {
      Navigator.popAndPushNamed(context, HomePage.routeName);
    } else {
      await prefs.setBool('seen', true);
      if (!mounted) return;
      // Navigator.popAndPushNamed(context, IntroPage.routeName);
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const IntroPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }

  @override
  void initState() {
    super.initState();
    checkFirstSeen();
  }
}