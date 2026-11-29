import 'package:flutter/material.dart';

void main() => runApp(const RoboConnectApp());

class RoboConnectApp extends StatelessWidget {
  const RoboConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF2867D8);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FNS RoboConnect',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
        scaffoldBackgroundColor: const Color(0xFFF4F7FC),
        useMaterial3: true,
      ),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  static const navy = Color(0xFF101D38);
  static const blue = Color(0xFF2867D8);

  @override
  Widget build(BuildContext context) {
    final modules = <_Module>[
      _Module(Icons.campaign_outlined, 'Campaign Dialer',
          'Outbound campaign workspace'),
      _Module(Icons.smart_toy_outlined, 'AI Voice Agent',
          'Female voice · Urdu · Roman Urdu · English'),
      _Module(Icons.account_tree_outlined, 'IVR System',
          'Caller menus and call routing'),
      _Module(Icons.headset_mic_outlined, 'Call Recordings',
          'Recording library and playback'),
      _Module(Icons.contacts_outlined, 'Contacts & CRM',
          'Customer directory and history'),
      _Module(Icons.analytics_outlined, 'Reports',
          'Call activity and campaign analytics'),
      _Module(Icons.business_outlined, 'Business Workspaces',
          'Separate company accounts'),
      _Module(Icons.settings_outlined, 'Integrations',
          'Phone, WhatsApp and AI services'),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        titleSpacing: 18,
        title: Row(
          children: [
            Image.asset('assets/fns_logo.jpg', width: 94, height: 40,
                fit: BoxFit.contain),
            const SizedBox(width: 9),
            const Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('FNS RoboConnect',
                    style: TextStyle(fontWeight: FontWeight.w800, color: navy)),
                Text('BUSINESS COMMUNICATION',
                    style: TextStyle(fontSize: 9, letterSpacing: 1.0,
                        color: Colors.blueGrey, fontWeight: FontWeight.w700)),
              ],
            )),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 17),
            child: Icon(Icons.account_circle_outlined, color: blue, size: 29),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF10264A), Color(0xFF2867D8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(color: Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  child: Image.asset('assets/fns_logo.jpg', width: 190,
                      height: 53, fit: BoxFit.contain),
                ),
                SizedBox(height: 14),
                Text('CLOUD COMMUNICATION CONTROL CENTER',
                    style: TextStyle(color: Color(0xFFD7E5FF),
                        fontSize: 10, letterSpacing: 1.2,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Text('One platform. Every conversation.',
                    style: TextStyle(color: Colors.white, fontSize: 21,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('Manage calls, AI assistance, campaigns and customer communication.',
                    style: TextStyle(color: Colors.white, height: 1.45)),
                SizedBox(height: 13),
                _StatusChip(),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text('Communication tools',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,
                  color: navy)),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: modules.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 11,
              crossAxisSpacing: 11,
              childAspectRatio: 1.15,
            ),
            itemBuilder: (context, index) {
              final item = modules[index];
              return Card(
                elevation: 0,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: Color(0xFFE7ECF4)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(13),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundColor: const Color(0xFFEDF3FF),
                        foregroundColor: blue,
                        child: Icon(item.icon),
                      ),
                      const Spacer(),
                      Text(item.title,
                          style: const TextStyle(fontWeight: FontWeight.bold,
                              color: navy, fontSize: 13)),
                      const SizedBox(height: 4),
                      Text(item.subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 10,
                              color: Colors.blueGrey, height: 1.3)),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          const Text('Business workspaces',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,
                  color: navy)),
          const SizedBox(height: 10),
          const _BusinessTile(
            icon: Icons.storefront,
            name: "FNS TRADER'S",
          ),
          const SizedBox(height: 8),
          const _BusinessTile(
            icon: Icons.local_pharmacy_outlined,
            name: 'Sheraz Medical & General Store',
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF7E8),
              borderRadius: BorderRadius.circular(13),
              border: Border.all(color: const Color(0xFFF1E2C2)),
            ),
            child: const Text(
              'Setup preview: live calls, WhatsApp messages and recordings are not active yet. Provider accounts, secure backend configuration, privacy controls and testing are required before launch.',
              style: TextStyle(fontSize: 11, height: 1.45,
                  color: Color(0xFF76591F)),
            ),
          ),
          const SizedBox(height: 18),
          const Center(
            child: Text('FNS RoboConnect · Android companion',
                style: TextStyle(color: Colors.blueGrey, fontSize: 11)),
          ),
        ],
      ),
    );
  }
}

class _Module {
  const _Module(this.icon, this.title, this.subtitle);
  final IconData icon;
  final String title;
  final String subtitle;
}

class _StatusChip extends StatelessWidget {
  const _StatusChip();

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(
          color: Colors.white24,
          borderRadius: BorderRadius.circular(30),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.hourglass_top, color: Colors.white, size: 14),
            SizedBox(width: 7),
            Text('Development preview',
                style: TextStyle(color: Colors.white,
                    fontWeight: FontWeight.w600, fontSize: 11)),
          ],
        ),
      );
}

class _BusinessTile extends StatelessWidget {
  const _BusinessTile({required this.icon, required this.name});
  final IconData icon;
  final String name;

  @override
  Widget build(BuildContext context) => Card(
        elevation: 0,
        color: Colors.white,
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: const Color(0xFFEDF3FF),
            foregroundColor: DashboardPage.blue,
            child: Icon(icon),
          ),
          title: Text(name,
              style: const TextStyle(fontSize: 13,
                  fontWeight: FontWeight.w700)),
          trailing: const Icon(Icons.chevron_right, color: Colors.blueGrey),
        ),
      );
}
