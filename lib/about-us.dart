import 'package:flutter/material.dart';
import 'package:smartsense_quest3/main-interface.dart'; // Import the main interface
import 'package:url_launcher/url_launcher.dart'; // REQUIRED: Add url_launcher to pubspec.yaml

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  // Helper method to launch URLs
  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    try {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        debugPrint('Could not launch $url');
      }
    } catch (e) {
      debugPrint('Error launching URL: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2E3F8),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 100,
        leading: Align(
          alignment: Alignment.centerLeft,
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MainInterface()),
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 12.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.arrow_back_ios,
                      color: Color(0xFF49225B), size: 16),
                  const SizedBox(width: 4),
                  Text(
                    'Back',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 16,
                      color: const Color(0xFF49225B),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        centerTitle: true,
        title: const SizedBox.shrink(),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40.0),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 20),
              const Text(
                'ABOUT US',
                style: TextStyle(
                  fontFamily: 'SmartSense',
                  fontSize: 26,
                  color: Color(0xFF49225B),
                ),
              ),
              const SizedBox(height: 16),
              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 14,
                    color: Color(0xFF49225B),
                    height: 1.5,
                  ),
                  children: [
                    TextSpan(text: 'We are Group 3 of '),
                    TextSpan(
                        text:
                            'Bachelor of Science in Computer Science (BSCS) 3-A (AI Specialization)',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    TextSpan(
                        text:
                            ', a team of four computer science students dedicated to developing innovative solutions that leverage artificial intelligence for social good. Our thesis, '),
                    TextSpan(
                        text:
                            'SmartSense: Augmented Reality (AR) Glasses for Audio-Visual to Text Translation as an Assistive Tool for Deaf Individuals',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    TextSpan(
                        text:
                            ', aims to bridge communication gaps for the deaf and hearing-impaired community by providing '),
                    TextSpan(
                        text:
                            'transcription, empowering them to engage and communicate more effectively.',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              const Center(
                child: Text(
                  'Development Team',
                  style: TextStyle(
                    fontFamily: 'SmartSense',
                    fontSize: 22,
                    color: Color(0xFF49225B),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // --- TEAM MEMBERS ---
              
              _buildTeamMember(
                name: 'Mark Andrei Encanto',
                role: 'Project Manager', 
                imagePath: 'assets/ENCANTO.png',
                githubUrl: 'https://github.com/Markndrei',
                email: 'markandrei.encanto@wvsu.edu.ph',
                linkedinUrl: 'www.linkedin.com/in/mark-andrei-encanto-962179351',
              ),

              _buildTeamMember(
                name: 'Cherilyn Marie Deocampo',
                role: 'UI/UX Designer', 
                imagePath: 'assets/DEOCAMPO.png',
                githubUrl: 'https://github.com/chiichann',
                email: 'cherilynmarie.deocampo@wvsu.edu.ph',
                linkedinUrl: 'https://www.linkedin.com/in/cherilyn-marie-deocampo-464938337/',
              ),

              _buildTeamMember(
                name: 'Chariz Dianne Falco',
                role: 'Developer, Cloud Engineer',
                imagePath: 'assets/FALCO.png',
                githubUrl: 'https://github.com/chariz1101',
                email: 'charizdianne.falco@wvsu.edu.ph',
                linkedinUrl: 'https://linkedin.com',
              ),

              _buildTeamMember(
                name: 'Ethan Gabriel Soncio',
                role: 'Developer, Cloud Analyst',
                imagePath: 'assets/SONCIO.png',
                githubUrl: 'https://github.com/Tzetha',
                email: 'ethangabriel.soncio@wvsu.edu.ph',
                linkedinUrl: 'https://www.linkedin.com/in/ethan-soncio-260816194/',
              ),
              
              const SizedBox(height: 40), // Bottom padding for scrolling
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Text(
          '© SMARTSENSE 2025',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 12,
            color: Color(0xFF49225B),
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }

  // Helper widget to avoid repeating code for every member
  Widget _buildTeamMember({
    required String name,
    required String role,
    required String imagePath,
    required String githubUrl,
    required String email,
    required String linkedinUrl,
  }) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          child: Image.asset(
            imagePath,
            width: 100,
            height: 100,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 100,
                height: 100,
                color: Colors.grey[300],
                child: const Icon(Icons.person, color: Colors.grey),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 16,
            color: Color(0xFF49225B),
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          role,
          style: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 14,
            color: Color(0xFF49225B),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // GitHub Button
            IconButton(
              icon: const Icon(Icons.computer), // Represents GitHub/Portfolio
              color: const Color(0xFF49225B),
              tooltip: 'GitHub / Portfolio',
              onPressed: () => _launchUrl(githubUrl),
            ),
            const SizedBox(width: 8),
            // Email Button
            IconButton(
              icon: const Icon(Icons.email),
              color: const Color(0xFF49225B),
              tooltip: 'Send Email',
              onPressed: () => _launchUrl('mailto:$email'),
            ),
            const SizedBox(width: 8),
            // LinkedIn Button
            IconButton(
              icon: Image.asset('assets/icons/linkedin.png', width: 24, height: 24),
              color: const Color(0xFF49225B),
              tooltip: 'LinkedIn',
              onPressed: () => _launchUrl(linkedinUrl),
            ),
          ],
        ),
        const SizedBox(height: 32), // Spacing between members
      ],
    );
  }
}