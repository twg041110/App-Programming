import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Week 04 · Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // AC1: 프로필 머리말
          const Row(
            children: [
              CircleAvatar(radius: 36, child: Icon(Icons.person, size: 40)),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '홍길동',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.school, size: 18),
                        SizedBox(width: 4),
                        Text('컴퓨터공학'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // AC2: 정보 카드 세 개
          const InfoCard(icon: Icons.favorite, title: '관심 분야', content: '앱 개발, Flutter'),
          const InfoCard(icon: Icons.flag, title: '이번 주 목표', content: '위젯으로 화면 구성하기'),
          const InfoCard(icon: Icons.phone, title: '연락 방법', content: '1234-5678'),
          const SizedBox(height: 20),
          // AC3: 버튼과 피드백
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('프로필을 확인했습니다')),
              );
            },
            child: const Text('프로필 확인'),
          ),
        ],
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.content,
  });

  final IconData icon;
  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(content),
      ),
    );
  }
}
