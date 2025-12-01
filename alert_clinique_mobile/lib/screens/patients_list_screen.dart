import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';

class Patient {
  final String id;
  final String name;
  final int age;
  final String gender;
  final String condition;
  final String status;
  final String lastVisit;
  final String phone;
  final String email;

  Patient({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.condition,
    required this.status,
    required this.lastVisit,
    required this.phone,
    required this.email,
  });
}

class PatientsListScreen extends StatefulWidget {
  const PatientsListScreen({super.key});

  @override
  State<PatientsListScreen> createState() => _PatientsListScreenState();
}

class _PatientsListScreenState extends State<PatientsListScreen> {
  String _searchQuery = '';
  String _statusFilter = 'all';

  final List<Patient> _mockPatients = [
    Patient(
      id: 'P-2847',
      name: 'Sophie Martin',
      age: 45,
      gender: 'F',
      condition: 'Hypertension sévère',
      status: 'critical',
      lastVisit: '2024-11-10',
      phone: '+33 6 12 34 56 78',
      email: 'sophie.martin@email.com',
    ),
    Patient(
      id: 'P-1923',
      name: 'Ahmed Benali',
      age: 62,
      gender: 'M',
      condition: 'Insuffisance cardiaque',
      status: 'high',
      lastVisit: '2024-11-08',
      phone: '+33 6 23 45 67 89',
      email: 'ahmed.benali@email.com',
    ),
    Patient(
      id: 'P-5612',
      name: 'Jean Lefebvre',
      age: 55,
      gender: 'M',
      condition: 'Diabète type 2',
      status: 'stable',
      lastVisit: '2024-11-09',
      phone: '+33 6 34 56 78 90',
      email: 'jean.lefebvre@email.com',
    ),
    Patient(
      id: 'P-3401',
      name: 'Fatima Alaoui',
      age: 38,
      gender: 'F',
      condition: 'Arythmie cardiaque',
      status: 'high',
      lastVisit: '2024-11-07',
      phone: '+33 6 45 67 89 01',
      email: 'fatima.alaoui@email.com',
    ),
    Patient(
      id: 'P-7829',
      name: 'Pierre Durand',
      age: 71,
      gender: 'M',
      condition: 'Hypertension',
      status: 'stable',
      lastVisit: '2024-11-06',
      phone: '+33 6 56 78 90 12',
      email: 'pierre.durand@email.com',
    ),
    Patient(
      id: 'P-4156',
      name: 'Leila Hassan',
      age: 29,
      gender: 'F',
      condition: 'Asthme sévère',
      status: 'critical',
      lastVisit: '2024-11-11',
      phone: '+33 6 67 89 01 23',
      email: 'leila.hassan@email.com',
    ),
    Patient(
      id: 'P-9234',
      name: 'Marc Bernard',
      age: 48,
      gender: 'M',
      condition: 'Cholestérol élevé',
      status: 'stable',
      lastVisit: '2024-11-05',
      phone: '+33 6 78 90 12 34',
      email: 'marc.bernard@email.com',
    ),
    Patient(
      id: 'P-6543',
      name: 'Amina Kaddour',
      age: 53,
      gender: 'F',
      condition: 'Arthrite rhumatoïde',
      status: 'stable',
      lastVisit: '2024-11-04',
      phone: '+33 6 89 01 23 45',
      email: 'amina.kaddour@email.com',
    ),
  ];

  List<Patient> get _filteredPatients {
    return _mockPatients.where((patient) {
      final matchesSearch = patient.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          patient.id.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesStatus = _statusFilter == 'all' || patient.status == _statusFilter;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'critical':
        return Colors.red;
      case 'high':
        return Colors.orange;
      case 'stable':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  String _getStatusLabel(String status, String Function(String) t) {
    switch (status) {
      case 'critical':
        return t('patients.critical');
      case 'high':
        return t('patients.high');
      case 'stable':
        return t('patients.stable');
      default:
        return status;
    }
  }

  void _handleViewDetails(String patientId) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Affichage des détails du patient $patientId')),
    );
  }

  void _handleContact(Patient patient) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Contacter ${patient.name}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text('Téléphone'),
              subtitle: Text(patient.phone),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Appel de ${patient.phone}')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Email'),
              subtitle: Text(patient.email),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Email à ${patient.email}')),
                );
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  void _handleExport() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Export de la liste des patients...')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final t = languageProvider.t;
    final isRTL = languageProvider.language == AppLanguage.ar;

    final stats = {
      'critical': _mockPatients.where((p) => p.status == 'critical').length,
      'high': _mockPatients.where((p) => p.status == 'high').length,
      'stable': _mockPatients.where((p) => p.status == 'stable').length,
    };

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(t('patients.title')),
          actions: [
            IconButton(
              icon: const Icon(Icons.download),
              onPressed: _handleExport,
              tooltip: t('common.export'),
            ),
          ],
        ),
        body: Column(
          children: [
            // Filters
            Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      hintText: t('patients.search'),
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: _statusFilter,
                    decoration: InputDecoration(
                      labelText: t('patients.filter'),
                      prefixIcon: const Icon(Icons.filter_list),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: [
                      DropdownMenuItem(value: 'all', child: Text(t('patients.all'))),
                      DropdownMenuItem(
                          value: 'critical', child: Text(t('patients.critical'))),
                      DropdownMenuItem(value: 'high', child: Text(t('patients.high'))),
                      DropdownMenuItem(value: 'stable', child: Text(t('patients.stable'))),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _statusFilter = value!;
                      });
                    },
                  ),
                ],
              ),
            ),

            // Statistics
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      context,
                      Colors.red,
                      'Critiques',
                      stats['critical'].toString(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      context,
                      Colors.orange,
                      'Risque élevé',
                      stats['high'].toString(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      context,
                      Colors.green,
                      'Stables',
                      stats['stable'].toString(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Patients List
            Expanded(
              child: _filteredPatients.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search_off, size: 64, color: Colors.grey.shade300),
                          const SizedBox(height: 16),
                          Text(
                            'Aucun patient trouvé',
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: _filteredPatients.length,
                      itemBuilder: (context, index) {
                        final patient = _filteredPatients[index];
                        return _buildPatientCard(context, patient, t);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    Color color,
    String label,
    String value,
  ) {
    return Card(
      elevation: 2,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPatientCard(
    BuildContext context,
    Patient patient,
    String Function(String) t,
  ) {
    final statusColor = _getStatusColor(patient.status);
    final statusLabel = _getStatusLabel(patient.status, t);

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => _handleViewDetails(patient.id),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.blue.shade600,
                    child: Text(
                      patient.name.split(' ').map((n) => n[0]).join('').toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          patient.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          patient.id,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Chip(
                    label: Text(
                      statusLabel,
                      style: TextStyle(fontSize: 10),
                    ),
                    backgroundColor: statusColor.withOpacity(0.1),
                    labelStyle: TextStyle(color: statusColor),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(Icons.person, size: 16, color: Colors.grey.shade600),
                  const SizedBox(width: 4),
                  Text(
                    '${patient.age} ${t('patients.age')}',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                  const SizedBox(width: 16),
                  Icon(Icons.favorite, size: 16, color: Colors.grey.shade600),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      patient.condition,
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 16, color: Colors.grey.shade600),
                  const SizedBox(width: 4),
                  Text(
                    '${t('patients.lastVisit')}: ${patient.lastVisit}',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _handleContact(patient),
                      icon: const Icon(Icons.phone, size: 16),
                      label: Text(t('patients.contact')),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _handleViewDetails(patient.id),
                      icon: const Icon(Icons.visibility, size: 16),
                      label: Text(t('patients.viewDetails')),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade600,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

