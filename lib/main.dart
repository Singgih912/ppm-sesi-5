import 'package:flutter/material.dart';
import 'models/registration_ticket.dart';
import 'screens/home_events_screen.dart';
import 'screens/registered_tickets_screen.dart';

void main() {
  runApp(const NusaEventHubApp());
}

class NusaEventHubApp extends StatelessWidget {
  const NusaEventHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NusaEvent Hub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF9A005A),
      ),
      home: const MainNavigationShell(),
    );
  }
}

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _currentIndex = 0;
  final List<RegistrationTicket> _tickets = [];

  void _handleTicketCreated(dynamic ticket) {
    if (ticket is RegistrationTicket) {
      setState(() {
        _tickets.insert(0, ticket);
        _currentIndex = 2;
      });
    }
  }

  void _handleCancelTicket(RegistrationTicket ticket) {
    setState(() {
      _tickets.removeWhere((item) => item.ticketCode == ticket.ticketCode);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titles = const [
      'NusaEvent Hub',
      'Galeri & Denah Venue',
      'Tiket Terdaftar',
    ];

    final pages = [
      HomeEventsScreen(
        modeIndex: 0,
        onTicketCreated: _handleTicketCreated,
      ),
      HomeEventsScreen(
        modeIndex: 1,
        onTicketCreated: _handleTicketCreated,
      ),
      RegisteredTicketsScreen(
        tickets: _tickets,
        onCancelTicket: _handleCancelTicket,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.hub_rounded,
                size: 20,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              titles[_currentIndex],
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: pages[_currentIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.event_note_outlined),
            selectedIcon: Icon(Icons.event_note),
            label: 'Seminar',
          ),
          const NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'Galeri & Denah',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _tickets.isNotEmpty,
              label: Text('${_tickets.length}'),
              child: const Icon(Icons.confirmation_number_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: _tickets.isNotEmpty,
              label: Text('${_tickets.length}'),
              child: const Icon(Icons.confirmation_number),
            ),
            label: 'Tiket Saya',
          ),
        ],
      ),
    );
  }
}