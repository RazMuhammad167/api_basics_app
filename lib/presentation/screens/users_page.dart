import 'package:flutter/material.dart';
import '../../domain/models/user_entity.dart';
import 'package:provider/provider.dart';
import '../widget/user_provider.dart'; // <--- THIS IS THE FIX

class UsersPage extends StatefulWidget {
  @override
  _UsersPageState createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<UserProvider>().fetchUsers());
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.9) {
        context.read<UserProvider>().fetchUsers();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("User Api App", style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              onChanged: (v) => context.read<UserProvider>().search(v),
              decoration: InputDecoration(
                hintText: "Search users...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xFFEDF2F7),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),
        ),
      ),
      body: Consumer<UserProvider>(
        builder: (context, provider, _) {
          if (provider.state == UserState.loading && provider.users.isEmpty) {
            return const Center(child: CircularProgressIndicator.adaptive());
          }
          if (provider.state == UserState.error && provider.users.isEmpty) {
            return Center(child: Text("Error: ${provider.error}"));
          }

          return RefreshIndicator(
            onRefresh: () => provider.fetchUsers(isRefresh: true),
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: provider.users.length + (provider.isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == provider.users.length) {
                  return const Padding(padding: EdgeInsets.all(16), child: Center(child: CircularProgressIndicator()));
                }
                final user = provider.users[index];
                return UserListItem(user: user);
              },
            ),
          );
        },
      ),
    );
  }
}

class UserListItem extends StatelessWidget {
  final UserEntity user;
  const UserListItem({required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: Colors.blueAccent.withOpacity(0.1),
          child: Text(user.name[0], style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold)),
        ),
        title: Text(user.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text(user.email, style: TextStyle(color: Colors.grey[600])),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      ),
    );
  }
}