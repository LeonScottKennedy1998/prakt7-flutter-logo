import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/logo.dart';

class LogoDetailScreen extends StatelessWidget {
  final Logo logo;

  const LogoDetailScreen({super.key, required this.logo});

  Future<void> _copyToClipboard(BuildContext context, String text, String message) async {
    await Clipboard.setData(ClipboardData(text: text));
    
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 8),
              Expanded(child: Text(message)),
            ],
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    }
  }

  void _showShareOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Поделиться информацией',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.link, color: Colors.blue),
                title: const Text('Скопировать ссылку на логотип'),
                subtitle: Text(logo.imageUrl.length > 30 
                    ? '${logo.imageUrl.substring(0, 30)}...' 
                    : logo.imageUrl),
                onTap: () {
                  Navigator.pop(context);
                  _copyToClipboard(
                    context, 
                    logo.imageUrl, 
                    'Ссылка на логотип скопирована!'
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.business, color: Colors.deepPurple),
                title: const Text('Скопировать название компании'),
                subtitle: Text(logo.name),
                onTap: () {
                  Navigator.pop(context);
                  _copyToClipboard(
                    context, 
                    logo.name, 
                    'Название компании скопировано!'
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.tag, color: Colors.orange),
                title: const Text('Скопировать тикер'),
                subtitle: Text(logo.ticker),
                onTap: () {
                  Navigator.pop(context);
                  _copyToClipboard(
                    context, 
                    logo.ticker, 
                    'Тикер скопирован!'
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.content_copy, color: Colors.green),
                title: const Text('Скопировать всё'),
                subtitle: const Text('Название, тикер и ссылка'),
                onTap: () {
                  Navigator.pop(context);
                  final allText = '''
                      Компания: ${logo.name}
                      Тикер: ${logo.ticker}
                      Логотип: ${logo.imageUrl}
                      ''';
                  _copyToClipboard(
                    context, 
                    allText, 
                    'Вся информация скопирована!'
                  );
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(logo.name),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () => _showShareOptions(context),
            tooltip: 'Поделиться',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Image.network(
                        logo.imageUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.broken_image,
                                size: 80,
                                color: Colors.grey.shade400,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Не удалось загрузить логотип',
                                style: TextStyle(color: Colors.grey.shade600),
                              ),
                            ],
                          );
                        },
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                  : null,
                            ),
                          );
                        },
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Информация о компании:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurple,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildInfoRow(
                            'Название:',
                            logo.name,
                            Icons.business,
                            context,
                          ),
                          const SizedBox(height: 8),
                          _buildInfoRow(
                            'Тикер:',
                            logo.ticker,
                            Icons.tag,
                            context,
                          ),
                          const SizedBox(height: 8),
                          _buildInfoRow(
                            'Ссылка:',
                            logo.imageUrl.length > 30 
                                ? '${logo.imageUrl.substring(0, 30)}...' 
                                : logo.imageUrl,
                            Icons.link,
                            context,
                            isLink: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    context,
                    icon: Icons.link,
                    label: 'Копировать ссылку',
                    color: Colors.blue,
                    onTap: () {
                      _copyToClipboard(
                        context, 
                        logo.imageUrl, 
                        'Ссылка на логотип скопирована!'
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildActionButton(
                    context,
                    icon: Icons.share,
                    label: 'Поделиться',
                    color: Colors.deepPurple,
                    onTap: () => _showShareOptions(context),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon, BuildContext context, {bool isLink = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Colors.deepPurple.shade300),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 2),
              if (isLink)
                GestureDetector(
                  onTap: () {
                    _copyToClipboard(
                      context, 
                      logo.imageUrl, 
                      'Ссылка скопирована!'
                    );
                  },
                  child: Text(
                    value,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.blue.shade700,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                )
              else
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),
            ],
          ),
        ),
        IconButton(
          icon: Icon(Icons.copy, size: 18, color: Colors.grey.shade600),
          onPressed: () {
            String textToCopy = '';
            String message = '';
            
            if (label.contains('Название')) {
              textToCopy = logo.name;
              message = 'Название компании скопировано!';
            } else if (label.contains('Тикер')) {
              textToCopy = logo.ticker;
              message = 'Тикер скопирован!';
            } else if (label.contains('Ссылка')) {
              textToCopy = logo.imageUrl;
              message = 'Ссылка скопирована!';
            }
            
            _copyToClipboard(context, textToCopy, message);
          },
        ),
      ],
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }
}