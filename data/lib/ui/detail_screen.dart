// lib/screens/detail_screen.dart - NEW FILE for Detail Page
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/siswa.dart';
import 'form_screen.dart';

class DetailScreen extends StatelessWidget {
  final Siswa siswa;

  const DetailScreen({super.key, required this.siswa});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(siswa.namaLengkap),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => FormScreen(siswa: siswa, isEdit: true),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Canggih Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal, Colors.teal.shade300],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Hero(
                    tag: 'avatar_${siswa.id}',
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white,
                      child: Text(
                        siswa.namaLengkap.isNotEmpty ? siswa.namaLengkap[0].toUpperCase() : 'S',
                        style: const TextStyle(fontSize: 32, color: Colors.teal, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          siswa.namaLengkap,
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'NISN: ${siswa.nisn}',
                          style: const TextStyle(fontSize: 16, color: Colors.white70),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${siswa.jenisKelamin} • ${siswa.agama}',
                          style: const TextStyle(fontSize: 14, color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Detail Section - Canggih Cards
            _buildDetailCard(
              title: 'Informasi Pribadi',
              icon: Icons.person,
              color: Colors.blue,
              children: [
                _buildDetailItem('TTL', '${siswa.tempatLahir}, ${DateFormat('dd/MM/yyyy').format(siswa.tanggalLahir)}', Icons.calendar_today),
                _buildDetailItem('No. Telp', siswa.noTelp, Icons.phone),
                _buildDetailItem('NIK', siswa.nik, Icons.credit_card),
              ],
            ),
            
            const SizedBox(height: 16),
            
            _buildDetailCard(
              title: 'Alamat',
              icon: Icons.home,
              color: Colors.green,
              children: [
                _buildDetailItem('Jalan & RT/RW', '${siswa.jalan} RT/RW ${siswa.rtRw}', Icons.home_filled),
                _buildDetailItem('Dusun', siswa.dusun, Icons.home),
                _buildDetailItem('Desa/Kecamatan', '${siswa.desa}, ${siswa.kecamatan}', Icons.location_city),
                _buildDetailItem('Kabupaten', '${siswa.kabupaten}, ${siswa.provinsi} ${siswa.kodePos}', Icons.map),
              ],
            ),
            
            const SizedBox(height: 16),
            
            _buildDetailCard(
              title: 'Orang Tua/Wali',
              icon: Icons.family_restroom,
              color: Colors.purple,
              children: [
                _buildParentDetail('Ayah', siswa.namaAyah, siswa.alamatAyah, Icons.man),
                _buildParentDetail('Ibu', siswa.namaIbu, siswa.alamatIbu, Icons.woman),
                if (siswa.namaWali != null)
                  _buildParentDetail('Wali', siswa.namaWali!, siswa.alamatWali!, Icons.family_restroom),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard({
    required String title,
    required IconData icon,
    required Color color,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.grey[600], size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParentDetail(String title, String nama, String alamat, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.purple.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.purple.shade100),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.purple.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: Colors.purple, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$title: $nama',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Alamat: $alamat',
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}