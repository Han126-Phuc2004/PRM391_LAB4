import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ex4 - Group List View Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const GroupListScreen(),
    );
  }
}

class Member {
  final String name;
  final Color avatarColor;

  Member({required this.name, required this.avatarColor});

  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return parts[0][0].toUpperCase();
  }
}

class TeamGroup {
  final String teamName;
  final List<Member> members;

  TeamGroup({required this.teamName, required this.members});
}

class GroupListScreen extends StatelessWidget {
  const GroupListScreen({super.key});

  final List<TeamGroup> groups = const [];

  List<TeamGroup> get _groups => [
    TeamGroup(
      teamName: 'Team A',
      members: [
        Member(name: 'Klay Lewis',    avatarColor: Color(0xFF5C6BC0)),
        Member(name: 'Ehsan Woodard', avatarColor: Color(0xFFAB47BC)),
        Member(name: 'River Bains',   avatarColor: Color(0xFF78909C)),
      ],
    ),
    TeamGroup(
      teamName: 'Team B',
      members: [
        Member(name: 'Toyah Downs', avatarColor: Color(0xFFEF5350)),
        Member(name: 'Tyla Kane',   avatarColor: Color(0xFF26A69A)),
      ],
    ),
    TeamGroup(
      teamName: 'Team C',
      members: [
        Member(name: 'Marcus Romero', avatarColor: Color(0xFFFFA726)),
        Member(name: 'Farrah Parkes', avatarColor: Color(0xFF7E57C2)),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2196F3),
        title: const Text(
          'Group List View Demo',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      backgroundColor: const Color(0xFFF5F5F5),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: _groups.length,
        itemBuilder: (context, groupIndex) {
          final group = _groups[groupIndex];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Team header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
                child: Text(
                  group.teamName,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              // Members
              ...group.members.map((member) => _buildMemberTile(member)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMemberTile(Member member) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: member.avatarColor,
          child: Text(
            member.initials,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
        title: Text(
          member.name,
          style: const TextStyle(
            fontSize: 15,
            color: Colors.black87,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: Colors.grey,
        ),
        onTap: () {},
      ),
    );
  }
}