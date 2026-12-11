import 'package:flutter/material.dart';

import '../../services/media_library_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _mediaLibrary = MediaLibraryService();
  bool _isScanning = false;
  String _status = 'Your photos stay on this device.';
  int? _imageCount;

  Future<void> _startScan() async {
    setState(() {
      _isScanning = true;
      _status = 'Checking media access…';
    });

    try {
      final granted = await _mediaLibrary.requestImageAccess();
      if (!granted) {
        setState(() => _status = 'Allow photo access to scan your library.');
        return;
      }
      final count = await _mediaLibrary.getImageCount();
      setState(() {
        _imageCount = count;
        _status = 'Local scan complete. No photos were uploaded.';
      });
    } catch (_) {
      setState(() => _status = 'Media scan is not available on this device yet.');
    } finally {
      if (mounted) setState(() => _isScanning = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PhotoMind AI', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            tooltip: 'Privacy',
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: 'PhotoMind AI',
              applicationVersion: '0.1.0',
              children: const [
                Text('Media analysis is designed to run on your device. Nothing is deleted without your confirmation.'),
              ],
            ),
            icon: const Icon(Icons.shield_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2448B8), Color(0xFF5578E8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.auto_awesome, color: Colors.white, size: 30),
                  SizedBox(height: 18),
                  Text(
                    'Organize smarter.\nKeep what matters.',
                    style: TextStyle(color: Colors.white, fontSize: 25, height: 1.15, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Find duplicates, documents and clutter with on-device intelligence.',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Your library', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        const Icon(Icons.photo_library_outlined, size: 30),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _imageCount == null ? 'Not scanned yet' : '$_imageCount images found',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _isScanning ? null : _startScan,
                        icon: _isScanning
                            ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                            : const Icon(Icons.document_scanner_outlined),
                        label: Text(_isScanning ? 'Scanning…' : 'Scan my device'),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(_status, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Explore categories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            const _CategoryTile(icon: Icons.screenshot, title: 'Screenshots', subtitle: 'Review screen captures'),
            const _CategoryTile(icon: Icons.description_outlined, title: 'Documents & bills', subtitle: 'Find useful paper records'),
            const _CategoryTile(icon: Icons.content_copy, title: 'Duplicates', subtitle: 'Review similar images'),
            const _CategoryTile(icon: Icons.image_not_supported_outlined, title: 'Blurry & low quality', subtitle: 'Decide what you want to keep'),
            const SizedBox(height: 12),
            const Text(
              'PhotoMind AI only suggests. You stay in control of every cleanup action.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.icon, required this.title, required this.subtitle});

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 9),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(icon, color: Theme.of(context).colorScheme.primary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
