import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_provider.dart';

class CashCountPage extends StatefulWidget {
  const CashCountPage({super.key});

  @override
  State<CashCountPage> createState() => _CashCountPageState();
}

class _CashCountPageState extends State<CashCountPage> {
  final TextEditingController _cashController = TextEditingController();
  final TextEditingController _cardsController = TextEditingController();
  final TextEditingController _othersController = TextEditingController();
  
  double _cash = 0.0;
  double _cards = 0.0;
  double _others = 0.0;
  double _total = 0.0;

  @override
  void initState() {
    super.initState();
    _updateTotal();
  }

  void _updateTotal() {
    setState(() {
      _total = _cash + _cards + _others;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Arqueo de Caja'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: _showHistory,
          ),
        ],
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Resumen de ventas del día
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Resumen del Día',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: _buildSummaryCard(
                                'Total Ventas',
                                '\$${provider.totalSales.toStringAsFixed(2)}',
                                Colors.green,
                                Icons.attach_money,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _buildSummaryCard(
                                'Número de Ventas',
                                '${provider.sales.length}',
                                Colors.blue,
                                Icons.receipt,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Formulario de arqueo
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Cierre de Venta',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Efectivo
                        TextFormField(
                          controller: _cashController,
                          decoration: const InputDecoration(
                            labelText: 'Efectivo',
                            prefixIcon: Icon(Icons.money),
                            border: OutlineInputBorder(),
                            prefixText: '\$ ',
                          ),
                          keyboardType: TextInputType.number,
                          onChanged: (value) {
                            _cash = double.tryParse(value) ?? 0.0;
                            _updateTotal();
                          },
                        ),

                        const SizedBox(height: 16),

                        // Tarjetas
                        TextFormField(
                          controller: _cardsController,
                          decoration: const InputDecoration(
                            labelText: 'Tarjetas',
                            prefixIcon: Icon(Icons.credit_card),
                            border: OutlineInputBorder(),
                            prefixText: '\$ ',
                          ),
                          keyboardType: TextInputType.number,
                          onChanged: (value) {
                            _cards = double.tryParse(value) ?? 0.0;
                            _updateTotal();
                          },
                        ),

                        const SizedBox(height: 16),

                        // Otros
                        TextFormField(
                          controller: _othersController,
                          decoration: const InputDecoration(
                            labelText: 'Otros',
                            prefixIcon: Icon(Icons.more_horiz),
                            border: OutlineInputBorder(),
                            prefixText: '\$ ',
                          ),
                          keyboardType: TextInputType.number,
                          onChanged: (value) {
                            _others = double.tryParse(value) ?? 0.0;
                            _updateTotal();
                          },
                        ),

                        const SizedBox(height: 20),

                        // Total
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            border: Border.all(color: Colors.green),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            children: [
                              const Text(
                                'Total Arqueo',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '\$${_total.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Botones de acción
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: _clearForm,
                                icon: const Icon(Icons.clear),
                                label: const Text('Limpiar'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: _total > 0 ? _saveCashCount : null,
                                icon: const Icon(Icons.save),
                                label: const Text('Guardar Arqueo'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Historial de arqueos recientes
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Arqueos Recientes',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildRecentCashCounts(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentCashCounts() {
    // Simulación de arqueos recientes
    final recentCounts = [
      {'date': 'Hoy', 'cash': 150.0, 'cards': 75.0, 'others': 25.0, 'total': 250.0},
      {'date': 'Ayer', 'cash': 200.0, 'cards': 100.0, 'others': 50.0, 'total': 350.0},
      {'date': '2 días', 'cash': 120.0, 'cards': 80.0, 'others': 30.0, 'total': 230.0},
    ];

    if (recentCounts.isEmpty) {
      return const Text(
        'No hay arqueos registrados',
        style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
      );
    }

    return Column(
      children: recentCounts.map((count) => Card(
        margin: const EdgeInsets.only(bottom: 8),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.blue.shade100,
            child: const Icon(Icons.account_balance_wallet, color: Colors.blue),
          ),
          title: Text('Arqueo - ${count['date']}'),
          subtitle: Text('Total: \$${(count['total'] as double).toStringAsFixed(2)}'),
          trailing: TextButton(
            onPressed: () => _viewCashCountDetails(count),
            child: const Text('Ver'),
          ),
        ),
      )).toList(),
    );
  }

  void _clearForm() {
    setState(() {
      _cashController.clear();
      _cardsController.clear();
      _othersController.clear();
      _cash = 0.0;
      _cards = 0.0;
      _others = 0.0;
      _total = 0.0;
    });
  }

  void _saveCashCount() {
    if (_total <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('El total debe ser mayor a 0'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar Arqueo'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Efectivo: \$${_cash.toStringAsFixed(2)}'),
            Text('Tarjetas: \$${_cards.toStringAsFixed(2)}'),
            Text('Otros: \$${_others.toStringAsFixed(2)}'),
            const Divider(),
            Text(
              'Total: \$${_total.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _performCashCount();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
  }

  void _performCashCount() {
    // Aquí se guardaría el arqueo en la base de datos
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Arqueo guardado: \$${_total.toStringAsFixed(2)}'),
        backgroundColor: Colors.green,
      ),
    );
    
    _clearForm();
  }

  void _showHistory() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Historial de Arqueos'),
        content: SizedBox(
          width: double.maxFinite,
          height: 300,
          child: ListView.builder(
            itemCount: 10, // Simulación
            itemBuilder: (context, index) {
              final date = DateTime.now().subtract(Duration(days: index));
              return ListTile(
                leading: const Icon(Icons.account_balance_wallet),
                title: Text('Arqueo ${date.day}/${date.month}/${date.year}'),
                subtitle: Text('Total: \$${(100 + index * 50).toStringAsFixed(2)}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  void _viewCashCountDetails(Map<String, dynamic> count) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Detalles - ${count['date']}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildDetailRow('Efectivo', count['cash'] as double),
            _buildDetailRow('Tarjetas', count['cards'] as double),
            _buildDetailRow('Otros', count['others'] as double),
            const Divider(),
            _buildDetailRow('Total', count['total'] as double, isTotal: true),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, double value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 16 : 14,
            ),
          ),
          Text(
            '\$${value.toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 16 : 14,
              color: isTotal ? Colors.green : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
