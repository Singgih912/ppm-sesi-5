import '../models/event_item.dart';

const List<String> eventCategories = [
  'All',
  'AI',
  'Mobile',
  'IoT',
  'Cybersecurity',
];

const List<EventItem> sampleEvents = [
  EventItem(
    id: 'EVT-01',
    title: 'Applied Generative AI & Agentic Workflows',
    category: 'AI',
    speaker: 'Dr. Raka Pratama',
    dateLabel: '14 Des 2026',
    timeLabel: '09:00 - 12:00 WIB',
    venue: 'Auditorium Utama Lt. 3',
    availableSeats: 45,
    baseFee: 50000,
    posterBadge: 'AI SUMMIT',
    description:
        'Workshop praktis merancang pipeline AI, evaluasi prompt, dan integrasi model cerdas pada aplikasi modern.',
  ),
  EventItem(
    id: 'EVT-02',
    title: 'Flutter Architecture & Reactive UI Mastery',
    category: 'Mobile',
    speaker: 'Nadia Kusuma, M.Kom.',
    dateLabel: '15 Des 2026',
    timeLabel: '13:00 - 16:00 WIB',
    venue: 'Lab Rekayasa Perangkat Lunak 2',
    availableSeats: 30,
    baseFee: 35000,
    posterBadge: 'MOBILE DEV',
    description:
        'Membangun aplikasi Flutter yang rapi, responsif, bebas overflow, dan mudah dirawat pada skala proyek tim.',
  ),
  EventItem(
    id: 'EVT-03',
    title: 'Smart Telemetry dengan ESP32 & MQTT',
    category: 'IoT',
    speaker: 'Bagas Wijaya',
    dateLabel: '16 Des 2026',
    timeLabel: '09:30 - 12:30 WIB',
    venue: 'Smart IoT Studio Lt. 2',
    availableSeats: 25,
    baseFee: 45000,
    posterBadge: 'IOT LAB',
    description:
        'Hands-on menghubungkan sensor lingkungan ke broker MQTT dan dashboard pemantauan secara real-time.',
  ),
  EventItem(
    id: 'EVT-04',
    title: 'Web & API Penetration Testing Fundamentals',
    category: 'Cybersecurity',
    speaker: 'Dimas Saputra, CEH',
    dateLabel: '17 Des 2026',
    timeLabel: '13:30 - 16:30 WIB',
    venue: 'Ruang Seminar Keamanan Siber',
    availableSeats: 35,
    baseFee: 55000,
    posterBadge: 'SEC OPS',
    description:
        'Mengenali kerentanan umum pada aplikasi web dan REST API serta strategi mitigasi yang tepat.',
  ),
];