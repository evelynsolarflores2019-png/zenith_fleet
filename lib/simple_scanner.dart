import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_provider.dart';
import 'models/product.dart';

class SimpleScannerScreen extends StatefulWidget {
  const SimpleScannerScreen({super.key});

  @override
  State<SimpleScannerScreen> createState() => _SimpleScannerScreenState();
}

class _SimpleScannerScreenState extends State<SimpleScannerScreen> {
  final TextEditingController _codeController = TextEditingController();
  bool isScanning = false;

  void _scanCode() {
    final code = _codeController.text.trim();
    if (code.isEmpty) return;

    setState(() {
      isScanning = true;
    });

    // Buscar producto por código de barras
    final appProvider = Provider.of<AppProvider>(context, listen: false);
    final product = appProvider.findProductByCode(code);

    if (product != null) {
      // Producto encontrado, agregar al carrito
      appProvider.addToCart(product);
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✅ Producto agregado: ${product.name}'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      // Producto no encontrado
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Producto no encontrado: $code'),
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 2),
        ),
      );
    }

    // Permitir nuevo escaneo después de un breve delay
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          isScanning = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escáner Simple'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icono de escáner
            const Icon(
              Icons.qr_code_scanner,
              size: 100,
              color: Colors.purple,
            ),
            const SizedBox(height: 30),
            
            // Título
            const Text(
              'Escáner de Productos',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),
            const SizedBox(height: 10),
            
            const Text(
              'Ingresa el código de barras del producto',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            
            // Campo de entrada
            TextField(
              controller: _codeController,
              decoration: const InputDecoration(
                hintText: 'Ej: 123456789',
                prefixIcon: Icon(Icons.qr_code),
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.purple, width: 2),
                ),
              ),
              onSubmitted: (_) => _scanCode(),
            ),
            const SizedBox(height: 20),
            
            // Botón de escanear
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isScanning ? null : _scanCode,
                icon: isScanning 
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.qr_code_scanner),
                label: Text(isScanning ? 'Procesando...' : 'Escanear'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // Códigos de prueba
            const Text(
              'Códigos de prueba:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildQuickCodeButton('123456789'),
                _buildQuickCodeButton('987654321'),
                _buildQuickCodeButton('456789123'),
                _buildQuickCodeButton('789123456'),
                _buildQuickCodeButton('321654987'),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Volver'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[600],
                foregroundColor: Colors.white,
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Provider.of<AppProvider>(context, listen: false).clearCart();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Carrito limpiado'),
                    backgroundColor: Colors.orange,
                  ),
                );
              },
              icon: const Icon(Icons.clear_all),
              label: const Text('Limpiar Carrito'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickCodeButton(String code) {
    return InkWell(
      onTap: isScanning ? null : () {
        _codeController.text = code;
        _scanCode();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.purple.shade100,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.purple.shade300),
        ),
        child: Text(
          code,
          style: TextStyle(
            fontSize: 12,
            color: Colors.purple.shade700,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}



