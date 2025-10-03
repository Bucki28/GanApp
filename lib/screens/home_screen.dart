import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('GanApp'),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: Text('Menú Principal', style: TextStyle(fontSize: 18)),
              decoration: BoxDecoration(color: Colors.green[300]),
            ),
            ListTile(
              leading: Icon(Icons.inventory),
              title: Text('Inventario'),
              onTap: () {
                // Navegar a Inventario
              },
            ),
            ListTile(
              leading: Icon(Icons.shopping_cart),
              title: Text('Compras'),
              onTap: () {
                // Navegar a Compras
              },
            ),
            ListTile(
              leading: Icon(Icons.attach_money),
              title: Text('Ventas'),
              onTap: () {
                // Navegar a Ventas
              },
            ),
            ListTile(
              leading: Icon(Icons.account_balance_wallet),
              title: Text('Contabilidad'),
              onTap: () {
                // Navegar a Contabilidad
              },
            ),
            ListTile(
              leading: Icon(Icons.bar_chart),
              title: Text('Estadísticas'),
              onTap: () {
                // Navegar a Estadísticas
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Text(
          'Bienvenido a GanApp\nGestiona tu inventario, compras, ventas y más',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Acción rápida: agregar compra, venta o animal
        },
        child: Icon(Icons.add),
        tooltip: 'Agregar',
      ),
    );
  }
}
