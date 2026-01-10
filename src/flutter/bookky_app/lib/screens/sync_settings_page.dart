import 'package:flutter/material.dart';

class SyncSettingsPage extends StatefulWidget {
  const SyncSettingsPage({super.key});

  @override
  State<SyncSettingsPage> createState() => _SyncSettingsPageState();
}

class _SyncSettingsPageState extends State<SyncSettingsPage> {
  bool _syncEnabled = true;
  bool _syncBookmarks = true;
  bool _syncVocabulary = true;
  bool _syncProgress = true;
  bool _syncSettings = true;
  String _lastSyncTime = '2 saat önce';
  bool _isSyncing = false;

  Future<void> _performSync() async {
    setState(() {
      _isSyncing = true;
    });

    // Simulate sync process
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isSyncing = false;
      _lastSyncTime = 'Az önce';
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Senkronizasyon tamamlandı!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Senkronizasyon Ayarları'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sync toggle
            SwitchListTile(
              title: const Text('Senkronizasyonu Etkinleştir'),
              subtitle: const Text('Tüm cihazlarınız arasında verileri senkronize edin'),
              value: _syncEnabled,
              onChanged: (value) {
                setState(() {
                  _syncEnabled = value;
                });
              },
            ),
            
            const Divider(),
            
            // Sync options
            const Text(
              'Senkronize Edilecek Öğeler:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            
            const SizedBox(height: 16),
            
            SwitchListTile(
              title: const Text('Yer İmleri'),
              subtitle: const Text('Kaydedilen sayfalar ve bölümler'),
              value: _syncBookmarks,
              onChanged: _syncEnabled
                  ? (value) {
                      setState(() {
                        _syncBookmarks = value;
                      });
                    }
                  : null,
            ),
            
            SwitchListTile(
              title: const Text('Kelime Bilgisi'),
              subtitle: const Text('Kaydedilen kelimeler ve çeviriler'),
              value: _syncVocabulary,
              onChanged: _syncEnabled
                  ? (value) {
                      setState(() {
                        _syncVocabulary = value;
                      });
                    }
                  : null,
            ),
            
            SwitchListTile(
              title: const Text('İlerleme Durumu'),
              subtitle: const Text('Tamamlanan bölümler ve istatistikler'),
              value: _syncProgress,
              onChanged: _syncEnabled
                  ? (value) {
                      setState(() {
                        _syncProgress = value;
                      });
                    }
                  : null,
            ),
            
            SwitchListTile(
              title: const Text('Ayarlar'),
              subtitle: const Text('Kişiselleştirme ve tercihler'),
              value: _syncSettings,
              onChanged: _syncEnabled
                  ? (value) {
                      setState(() {
                        _syncSettings = value;
                      });
                    }
                  : null,
            ),
            
            const Divider(),
            
            // Last sync info
            ListTile(
              title: const Text('Son Senkronizasyon'),
              subtitle: Text(_lastSyncTime),
              trailing: _isSyncing
                  ? const CircularProgressIndicator()
                  : IconButton(
                      icon: const Icon(Icons.sync),
                      onPressed: _syncEnabled ? _performSync : null,
                    ),
            ),
            
            const SizedBox(height: 24),
            
            // Manual sync button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _syncEnabled ? _performSync : null,
                icon: const Icon(Icons.cloud_upload),
                label: const Text('Şimdi Senkronize Et'),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Device list
            const Text(
              'Bağlı Cihazlar:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            
            const SizedBox(height: 16),
            
            ListTile(
              leading: const Icon(Icons.computer, color: Colors.blue),
              title: const Text('Masaüstü Bilgisayar'),
              subtitle: const Text('Aktif - Son görülme: 1 saat önce'),
              trailing: const Icon(Icons.check_circle, color: Colors.green),
            ),
            
            ListTile(
              leading: const Icon(Icons.phone_android, color: Colors.green),
              title: const Text('Android Telefon'),
              subtitle: const Text('Aktif - Son görülme: 5 dakika önce'),
              trailing: const Icon(Icons.check_circle, color: Colors.green),
            ),
            
            ListTile(
              leading: const Icon(Icons.tablet_mac, color: Colors.orange),
              title: const Text('iPad'),
              subtitle: const Text('Çevrimdışı - Son görülme: 3 gün önce'),
              trailing: const Icon(Icons.error, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}