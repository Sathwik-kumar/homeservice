import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> services = [
    {'icon': Icons.build, 'name': 'Renovation'},
    {'icon': Icons.handyman, 'name': 'Handyman'},
    {'icon': Icons.home_work, 'name': 'Home shifting'},
    {'icon': Icons.grass, 'name': 'Gardening'},
    {'icon': Icons.cleaning_services, 'name': 'Declutter'},
    {'icon': Icons.format_paint, 'name': 'Painting'},
  ];

  final List<Map<String, String>> popularServices = [
    {'title': 'Kitchen Cleaning', 'image': 'assets/kitchen_cleaning.png'},
    {'title': 'Sofa Cleaning', 'image': 'assets/sofa_cleaning.png'},
    {'title': 'Full Home', 'image': 'assets/full_home.jpg'},
  ];

  final List<Map<String, String>> cleaningServices = [
    {'title': 'Kitchen Cleaning', 'image': 'assets/kitchen_cleaning2.jpg'},
    {'title': 'Sofa Cleaning', 'image': 'assets/sofa_cleaning.png'},
    {'title': 'Full Home', 'image': 'assets/full_home2.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Location Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 20),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Text(
                                'Home',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Icon(Icons.keyboard_arrow_down, size: 20),
                            ],
                          ),
                          const Text(
                            'Inner Circle, Connaught Place, New Delhi, Del...',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.search),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              
              // Hero Banner
              Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/hero_banner.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Service Icons Grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 3,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  children: services.map((service) {
                    return Column(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.blue, width: 2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            service['icon'],
                            color: Colors.blue,
                            size: 30,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          service['name'],
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 30),

              // Popular Services Section
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Popular Services',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 180,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: popularServices.length,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 140,
                      margin: const EdgeInsets.only(right: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 140,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                image: AssetImage(popularServices[index]['image']!),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.image,
                                size: 40,
                                color: Colors.grey[400],
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            popularServices[index]['title']!,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),

              // Cleaning Services Section
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Cleaning Services',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 180,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: cleaningServices.length,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 140,
                      margin: const EdgeInsets.only(right: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 140,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                image: AssetImage(cleaningServices[index]['image']!),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.image,
                                size: 40,
                                color: Colors.grey[400],
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            cleaningServices[index]['title']!,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),

              // Top Features Section
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.grey[50],
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildFeatureItem('assets/on_demand.png', 'On Demand /\nScheduled'),
                        _buildFeatureItem('assets/verified.png', 'Verified\nPartners'),
                        _buildFeatureItem('assets/satisfaction.png', 'Satisfaction\nGuarantee'),
                        _buildFeatureItem('assets/upfront.png', 'Upfront\nPricing'),
                        _buildFeatureItem('assets/professionals.png', 'Highly Trained\nProfessionals'),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Why Choose Us Section
              const Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.verified_user, size: 24),
                    SizedBox(width: 8),
                    Text(
                      'Why Choose Us',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              _buildWhyChooseCard(
                'assets/quality_badge.png',
                'Quality Assurance',
                'Your satisfaction is guaranteed',
              ),
              _buildWhyChooseCard(
                'assets/fixed_price.png',
                'Fixed Prices',
                'No hidden costs, all the prices are known\nand fixed before booking',
              ),
              _buildWhyChooseCard(
                'assets/hassle_free.png',
                'Hassel free',
                'convenient, time saving and secure',
              ),

              const SizedBox(height: 20),

              // Safety Measures Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20),
                color: const Color(0xFF2D2D2D),
                child: const Column(
                  children: [
                    Text(
                      'Best-in Class Safety Measures',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.all(24),
                color: Colors.grey[50],
                child: Column(
                  children: [
                    _buildSafetyItem(
                      Icons.masks,
                      'Usage of masks, gloves &\nSanitisers',
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Dictumet nullam mauris malesuada. Eget in condimentum porttitor nec tristique penatibus ipsum nunc.',
                    ),
                    const SizedBox(height: 24),
                    _buildSafetyItem(
                      Icons.social_distance,
                      'Low-contact Service\nExperience',
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Dictumet nullam mauris malesuada. Eget in condimentum porttitor nec tristique penatibus ipsum nunc.',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Footer
              Center(
                child: Column(
                  children: [
                    Text(
                      'HASSLE FREE',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[300],
                        letterSpacing: 2,
                      ),
                    ),
                    Text(
                      'QUALITY SERVICE',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[300],
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'V 1.0',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[400],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_giftcard),
            label: 'Rewards',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'My Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(String imagePath, String title) {
    return Column(
        children: [
        Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.contain,
            ),
            ),
        ),
        const SizedBox(height: 8),
        Text(
            title,
            style: const TextStyle(fontSize: 10),
            textAlign: TextAlign.center,
        ),
        ],
    );
    }

  Widget _buildWhyChooseCard(String imagePath, String title, String description) {
    return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
        ),
        child: Row(
        children: [
            Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.contain,
                ),
            ),
            ),
            const SizedBox(width: 16),
            Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text(
                    title,
                    style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    ),
                ),
                const SizedBox(height: 4),
                Text(
                    description,
                    style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                    ),
                ),
                ],
            ),
            ),
        ],
        ),
    );
    }

  Widget _buildSafetyItem(IconData icon, String title, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 30),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}