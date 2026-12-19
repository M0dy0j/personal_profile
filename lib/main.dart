import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

/// One contact link shown as a card on the profile screen.
class ContactLink {
  const ContactLink(this.title, this.icon, this.uri);

  final String title;
  final Widget icon;
  final Uri uri;
}

final List<ContactLink> links = [
  ContactLink('Gmail', Icon(Icons.email, color: const Color(0xFFA22121), size: 30),
      Uri(scheme: 'mailto', path: 'mody.aug@gmail.com')),
  ContactLink('GitHub', FaIcon(FontAwesomeIcons.github, color: Colors.black, size: 30),
      Uri.parse('https://github.com/M0dy0j')),
  ContactLink('Instagram', FaIcon(FontAwesomeIcons.instagram, color: const Color(0xFFA22121), size: 30),
      Uri.parse('https://www.instagram.com/m7md._.3ssam/')),
  ContactLink('Reels page', FaIcon(FontAwesomeIcons.film, color: Colors.deepPurple, size: 30),
      Uri.parse('https://www.instagram.com/m7md.vibes.ps/')),
  ContactLink('Mostaql', Icon(Icons.circle_outlined, color: Colors.blue, size: 30),
      Uri.parse('https://mostaql.com/u/M0hammed_Essam')),
  ContactLink('Telegram', FaIcon(FontAwesomeIcons.telegram, color: Colors.blue, size: 30),
      Uri.parse('https://t.me/M0hammed_Essam')),
  ContactLink('Snapchat', FaIcon(FontAwesomeIcons.snapchat, color: const Color(0xFFCECE4B), size: 30),
      Uri.parse('https://www.snapchat.com/add/mody.ess')),
  ContactLink('Facebook', FaIcon(FontAwesomeIcons.facebook, color: Colors.blue, size: 30),
      Uri.parse('https://www.facebook.com/profile.php?id=100004985297944')),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _open(BuildContext context, Uri uri) async {
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not open $uri')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 24),
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('images/P.JPG'),
            ),
            const Text(
              'Mohammed Essam',
              style: TextStyle(
                  color: Colors.white, fontSize: 40, fontFamily: 'Caveat'),
            ),
            Text(
              'Flutter developer',
              style: TextStyle(
                  color: Colors.blue[100], fontSize: 24, letterSpacing: 4),
            ),
            SizedBox(
              height: 20,
              width: 150,
              child: Divider(color: Colors.blue.shade100),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: links.length,
                itemBuilder: (context, i) {
                  final link = links[i];
                  return Card(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      leading: link.icon,
                      title: Text(link.title,
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w500)),
                      onTap: () => _open(context, link.uri),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
