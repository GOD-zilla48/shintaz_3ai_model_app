import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Shintaz'),
        backgroundColor: Colors.grey.shade900,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey.shade900,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Welcome to Shintaz - Your AI Companion',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              const Text(
                'Shintaz is an innovative AI-powered digit recognition tool designed to assist users in identifying handwritten digits with high accuracy. Built by a dedicated team, this app combines advanced machine learning models to provide a seamless experience. Explore the creators and mentors behind this project below.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // Mentor Box
              Card(
                color: Colors.grey.shade800,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Mentor',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF00BCD4),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const CircleAvatar(
                            radius: 30,
                            backgroundImage: AssetImage('assets/images/dr_p_sridharan.jpg'),
                            backgroundColor: Colors.transparent,
                          ),
                          const SizedBox(width: 16),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Dr. P Sridharan',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Guiding the team with expertise in AI and machine learning, ensuring the project’s success.',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Creators Box
              Card(
                color: Colors.grey.shade800,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Creators',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF00BCD4),
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildCreatorRow(
                        name: 'Indrajith Sreejith',
                        role: 'Lead Developer & Project Manager',
                        description:
                            'Architect of the app, overseeing development and integrating advanced AI models.',
                        imagePath: 'assets/images/indrajith_sreejith.jpg',
                      ),
                      const Divider(color: Colors.white24, height: 1),
                      _buildCreatorRow(
                        name: 'Sarang Sajeevan',
                        role: 'UI/UX Designer',
                        description:
                            'Crafted the intuitive and visually appealing interface of Shintaz.',
                        imagePath: 'assets/images/sarang_sajeevan.jpg',
                      ),
                      const Divider(color: Colors.white24, height: 1),
                      _buildCreatorRow(
                        name: 'Thejas Vinod',
                        role: 'Content Provider',
                        description:
                            'Curates and develops the app\'s educational content and training datasets, ensuring a rich user experience.',
                        imagePath: 'assets/images/thejas_vinod.jpg',
                      ),
                      const Divider(color: Colors.white24, height: 1),
                      _buildCreatorRow(
                        name: 'Sharo Rajesh',
                        role: 'Quality Assurance Lead',
                        description:
                            'Ensured the app’s reliability through rigorous testing and feedback.',
                        imagePath: 'assets/images/sharo_rajesh.jpg',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCreatorRow({
    required String name,
    required String role,
    required String description,
    required String imagePath,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage(imagePath),
            backgroundColor: Colors.transparent,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  role,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF00BCD4),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
