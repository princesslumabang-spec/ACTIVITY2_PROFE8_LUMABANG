import 'package:flutter/material.dart';

class AboutUsView extends StatelessWidget {
  const AboutUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Company Info Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'About AquaFlow',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'AquaFlow is your trusted partner for premium water delivery services. We are committed to providing clean, fresh, and high-quality water solutions for homes and businesses.',
                    style: TextStyle(color: Colors.grey[700], fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  const Row(
                    children: [
                      Icon(Icons.verified, color: Colors.blue),
                      SizedBox(width: 8),
                      Text('Certified Quality', style: TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Icon(Icons.local_shipping, color: Colors.blue),
                      SizedBox(width: 8),
                      Text('Fast Delivery', style: TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Icon(Icons.support_agent, color: Colors.blue),
                      SizedBox(width: 8),
                      Text('24/7 Support', style: TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Customer Feedback Section
            const Text(
              'Customer Feedback',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildChatBubble(
              isCustomer: true,
              message: "The water delivery service is amazing! Always on time and the water quality is excellent.",
              name: "Sarah Johnson",
            ),
            const SizedBox(height: 12),
            _buildChatBubble(
              isCustomer: false,
              message: "Thank you Sarah! We're so glad you're happy with our service. We always strive to deliver the best quality water to our customers.",
              name: "AquaFlow Team",
            ),
            const SizedBox(height: 12),
            _buildChatBubble(
              isCustomer: true,
              message: "The filtration system installation was professional and the team was very knowledgeable. Highly recommend!",
              name: "Mike Chen",
            ),
            const SizedBox(height: 12),
            _buildChatBubble(
              isCustomer: false,
              message: "We appreciate your feedback Mike! Our certified technicians are always ready to help with any water solution needs.",
              name: "AquaFlow Team",
            ),
            const SizedBox(height: 24),
            
            // Gallery Section
            const Text(
              'Gallery',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildGallery(),
          ],
        ),
      ),
    );
  }

  Widget _buildChatBubble({
    required bool isCustomer,
    required String message,
    required String name,
  }) {
    return Align(
      alignment: isCustomer ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isCustomer ? Colors.lightBlue.shade50 : Colors.blue.shade100,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: isCustomer ? const Radius.circular(4) : const Radius.circular(16),
            bottomRight: isCustomer ? const Radius.circular(16) : const Radius.circular(4),
          ),
          border: Border.all(
            color: isCustomer ? Colors.lightBlue.shade200 : Colors.blue.shade300,
          ),
        ),
        constraints: const BoxConstraints(
          maxWidth: 280,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isCustomer ? Colors.blue.shade700 : Colors.blue.shade800,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              message,
              style: TextStyle(
                color: Colors.grey[800],
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGallery() {
    return Column(
      children: [
        // First row
        Row(
          children: [
            Expanded(child: _buildGalleryItem('Water Delivery', Icons.local_shipping)),
            const SizedBox(width: 8),
            Expanded(child: _buildGalleryItem('Filtration Systems', Icons.filter_alt)),
          ],
        ),
        const SizedBox(height: 8),
        // Second row
        Row(
          children: [
            Expanded(child: _buildGalleryItem('Water Coolers', Icons.local_drink)),
            const SizedBox(width: 8),
            Expanded(child: _buildGalleryItem('Quality Testing', Icons.science)),
          ],
        ),
        const SizedBox(height: 8),
        // Third row
        Row(
          children: [
            Expanded(child: _buildGalleryItem('Customer Service', Icons.support_agent)),
            const SizedBox(width: 8),
            Expanded(child: _buildGalleryItem('Delivery Team', Icons.groups)),
          ],
        ),
      ],
    );
  }

  Widget _buildGalleryItem(String title, IconData icon) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 32, color: Colors.blue),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
