import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:kenz_cake/core/color.dart';
import 'package:kenz_cake/models/delivery_address.dart';
import 'package:kenz_cake/page/add_delivery_address_page.dart';
import 'package:kenz_cake/providers/delivery_provider.dart';
import 'package:kenz_cake/providers/auth_provider.dart';

class DeliveryAddressManagementPage extends StatefulWidget {
  const DeliveryAddressManagementPage({super.key});

  @override
  DeliveryAddressManagementPageState createState() =>
      DeliveryAddressManagementPageState();
}

class DeliveryAddressManagementPageState
    extends State<DeliveryAddressManagementPage> {
  bool _loaded = false;

  void _confirmDeleteAddress(DeliveryAddress address) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Hapus Alamat"),
          content: Text("Anda yakin ingin menghapus alamat ini?"),
          actions: <Widget>[
            TextButton(
              child: Text("Batal"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text("Hapus", style: TextStyle(color: Colors.red)),
              onPressed: () async {
                Navigator.of(context).pop();
                final authProvider =
                    Provider.of<AuthProvider>(context, listen: false);
                final deliveryProvider =
                    Provider.of<DeliveryProvider>(context, listen: false);

                if (authProvider.isAuthenticated && authProvider.user != null) {
                  try {
                    await deliveryProvider.removeDeliveryAddress(
                        address.id, authProvider.user!.uid);
                    if (mounted) {
                      deliveryProvider
                          .loadDeliveryAddresses(authProvider.user!.uid);
                    }
                  } catch (e) {
                    debugPrint("Error deleting address: $e");
                  }
                }
              },
            ),
          ],
        );
      },
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loaded) {
      _loaded = true;
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final deliveryProvider =
          Provider.of<DeliveryProvider>(context, listen: false);

      if (authProvider.isAuthenticated && authProvider.user != null) {
        deliveryProvider.loadDeliveryAddresses(authProvider.user!.uid);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Kelola Alamat Pengiriman',
          style: TextStyle(color: mainColor, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: mainColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final authProvider =
              Provider.of<AuthProvider>(context, listen: false);
          if (!authProvider.isAuthenticated) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Silakan login terlebih dahulu')),
            );
            return;
          }
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddDeliveryAddressPage(),
            ),
          ).then((_) {
            if (!mounted) return;
            if (authProvider.user != null) {
              final deliveryProvider =
                  Provider.of<DeliveryProvider>(context, listen: false);
              deliveryProvider.loadDeliveryAddresses(authProvider.user!.uid);
            }
          });
        },
        backgroundColor: mainColor,
        tooltip: 'Tambah Alamat Baru',
        child: Icon(Icons.add, color: Colors.white),
      ),
      body: Consumer<DeliveryProvider>(
        builder: (context, deliveryProvider, child) {
          if (deliveryProvider.isLoading) {
            return Center(
              child: CircularProgressIndicator(color: mainColor),
            );
          }

          if (!deliveryProvider.hasAddresses()) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_off, size: 100, color: Colors.grey),
                  SizedBox(height: 20),
                  Text(
                    'Belum ada alamat pengiriman',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Tekan tombol (+) untuk menambahkan alamat pengiriman',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: deliveryProvider.deliveryAddresses.length,
            itemBuilder: (context, index) {
              final address = deliveryProvider.deliveryAddresses[index];

              return Container(
                margin: EdgeInsets.only(bottom: 12),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: address.isDefault ? mainColor : Colors.grey.shade300,
                    width: address.isDefault ? 2 : 1,
                  ),
                  boxShadow: address.isDefault
                      ? [
                          BoxShadow(
                            color: mainColor,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ]
                      : null,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      address.name,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                  if (address.isDefault)
                                    Container(
                                      margin: EdgeInsets.only(left: 8),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: mainColor,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        'Default',
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              SizedBox(height: 4),
                              Text(
                                address.phone,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Text(
                      '${address.address}, ${address.city}, ${address.postalCode}',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        if (!address.isDefault)
                          Expanded(
                            child: TextButton.icon(
                              onPressed: () async {
                                final authProvider = Provider.of<AuthProvider>(
                                    context,
                                    listen: false);
                                if (authProvider.user != null) {
                                  await deliveryProvider.setDefaultAddress(
                                    address.id,
                                    authProvider.user!.uid,
                                  );
                                }
                              },
                              icon: Icon(Icons.check_circle_outline,
                                  color: mainColor),
                              label: Text(
                                'Jadikan Default',
                                style: TextStyle(color: mainColor),
                              ),
                            ),
                          ),
                        Expanded(
                          child: TextButton.icon(
                            onPressed: () {
                              final authProvider = Provider.of<AuthProvider>(
                                  context,
                                  listen: false);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AddDeliveryAddressPage(
                                    addressToEdit: address,
                                  ),
                                ),
                              ).then((_) {
                                if (mounted && authProvider.user != null) {
                                  deliveryProvider.loadDeliveryAddresses(
                                      authProvider.user!.uid);
                                }
                              });
                            },
                            icon: Icon(Icons.edit, color: mainColor),
                            label: Text(
                              'Edit',
                              style: TextStyle(color: mainColor),
                            ),
                          ),
                        ),
                        Expanded(
                          child: TextButton.icon(
                            onPressed: () {
                              _confirmDeleteAddress(address);
                            },
                            icon: Icon(Icons.delete_outline, color: Colors.red),
                            label: Text(
                              'Hapus',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
