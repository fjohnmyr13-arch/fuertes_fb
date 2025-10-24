import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                NotificationItem(
                  profileImage: 'assets/user1.jpg',
                  title: 'John liked your post',
                  subtitle: '2 hours ago',
                ),
                NotificationItem(
                  profileImage: 'assets/user2.jpg',
                  title: 'Anna commented on your photo',
                  subtitle: '5 hours ago',
                ),
                // Add more NotificationItem widgets as needed
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NotificationItem extends StatelessWidget {
  final String profileImage;
  final String title;
  final String subtitle;

  const NotificationItem({
    Key? key,
    required this.profileImage,
    required this.title,
    required this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: AssetImage(profileImage),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.more_vert),
    );
  }
}