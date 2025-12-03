import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Future<void> _clearCache() async {
    await CachedNetworkImage.evictFromCache('all');
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cache de imagens limpo com sucesso!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            const Text(
              'Configurações',
              style: TextStyle(
                color: Color(0xFF97CE4C),
                fontSize: 28,
                fontWeight: FontWeight.bold,
                shadows: [Shadow(color: Color(0xFF97CE4C), blurRadius: 10)],
              ),
            ),
            const SizedBox(height: 32),
            _buildSection(
              context,
              title: 'Geral',
              children: [
                ListTile(
                  leading: const Icon(Icons.info_outline, color: Colors.white),
                  title: const Text('Versão do App'),
                  trailing: const Text(
                    '1.0.0',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.api, color: Colors.white),
                  title: const Text('API'),
                  subtitle: const Text('Rick and Morty API'),
                  trailing: const Icon(
                    Icons.info,
                    color: Colors.grey,
                    size: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildSection(
              context,
              title: 'Armazenamento',
              children: [
                ListTile(
                  leading: const Icon(Icons.delete_outline, color: Colors.red),
                  title: const Text('Limpar Cache de Imagens'),
                  onTap: _clearCache,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            title.toUpperCase(),
            style: TextStyle(
              color: const Color(0xFF24CFA6).withValues(alpha: 0.8),
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0xFF152A3A),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}
