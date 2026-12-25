import '../models/emergency_contact.dart';

const List<EmergencyContact> kDefaultSystemContacts = [
  EmergencyContact(
    id: 'sys_112',
    name: 'National Emergency',
    role: 'All-in-One Helpline',
    phone: '112',
    notes: 'Police, Fire, Ambulance & Disaster response (India / EU / GSM)',
    isSystem: true,
  ),
  EmergencyContact(
    id: 'sys_1078',
    name: 'Disaster Management',
    role: 'NDMA Control Room',
    phone: '1078',
    notes: '24x7 National Disaster Management helpline',
    isSystem: true,
  ),
  EmergencyContact(
    id: 'sys_100',
    name: 'Police Emergency',
    role: 'Law Enforcement',
    phone: '100',
    notes: 'Immediate police assistance and rescue coordination',
    isSystem: true,
  ),
  EmergencyContact(
    id: 'sys_101',
    name: 'Fire & Rescue',
    role: 'Fire Brigade',
    phone: '101',
    notes: 'Fire outbreaks, gas leaks, and entrapment rescues',
    isSystem: true,
  ),
  EmergencyContact(
    id: 'sys_108',
    name: 'Medical Ambulance',
    role: 'Emergency Medical Services',
    phone: '108',
    notes: 'Trauma care, acute illness, and emergency ambulance dispatch',
    isSystem: true,
  ),
];
