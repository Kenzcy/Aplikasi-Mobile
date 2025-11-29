import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:kenz_cake/core/color.dart';
import 'package:kenz_cake/models/delivery_address.dart';
import 'package:kenz_cake/page/payment_method_page.dart';
import 'package:kenz_cake/page/add_delivery_address_page.dart';
import 'package:kenz_cake/providers/delivery_provider.dart';
import 'package:kenz_cake/providers/auth_provider.dart';

class DeliveryAddressSelectionPage extends StatefulWidget {
  final double totalAmount;

  const DeliveryAddressSelectionPage({super.key, required this.totalAmount});

  @override
  DeliveryAddressSelectionPageState createState() =>
      DeliveryAddressSelectionPageState();
}

class DeliveryAddressSelectionPageState
    extends State<DeliveryAddressSelectionPage> {
  DeliveryAddress? selectedAddress;
  bool _loaded = false;
  bool _defaultAddressSet = false;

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
          'Pilih Alamat Pengiriman',
          style: TextStyle(color: mainColor, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: mainColor),
          onPressed: () => Navigator.pop(context),
        ),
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
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      final authProvider =
                          Provider.of<AuthProvider>(context, listen: false);
                      final deliveryProvider =
                          Provider.of<DeliveryProvider>(context, listen: false);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AddDeliveryAddressPage(),
                        ),
                      ).then((_) {
                        // Refresh addresses after returning from add page
                        if (mounted) {
                          if (authProvider.isAuthenticated &&
                              authProvider.user != null) {
                            deliveryProvider
                                .loadDeliveryAddresses(authProvider.user!.uid);
                          }
                        }
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: mainColor,
                      padding:
                          EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text(
                      'Tambah Alamat Baru',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ],
              ),
            );
          }

          // Auto-select the default address on first load
          if (!_defaultAddressSet && deliveryProvider.hasAddresses()) {
            final addresses = deliveryProvider.deliveryAddresses;
            final defaultAddress = addresses.firstWhere(
              (addr) => addr.isDefault,
              orElse: () => addresses.first,
            );
            _defaultAddressSet = true;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                setState(() {
                  selectedAddress = defaultAddress;
                });
              }
            });
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: deliveryProvider.deliveryAddresses.length,
                  itemBuilder: (context, index) {
                    final address = deliveryProvider.deliveryAddresses[index];
                    final isSelected = selectedAddress?.id == address.id;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedAddress = address;
                        });
                      },
                      child: Container(
                        margin: EdgeInsets.only(bottom: 12),
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          
                          color: isSelected
                              ? mainColor
                              : Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color:
                                isSelected ? mainColor : Colors.grey.shade300,
                            width: isSelected ? 2 : 1,
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    
                                    color: mainColor,
                                    blurRadius: 10,
                                    offset: Offset(0, 5),
                                  ),
                                ]
                              : null,
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                
                                color: isSelected
                                    ? Colors.white
                                    : mainColor,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.location_on,
                                color: isSelected ? mainColor : Colors.white,
                                size: 20,
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        address.name,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: isSelected
                                              ? mainColor
                                              : Colors.black87,
                                        ),
                                      ),
                                      if (address.isDefault)
                                        Container(
                                          margin: EdgeInsets.only(left: 8),
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: isSelected
                                                ? mainColor
                                                : mainColor,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: Text(
                                            'Default',
                                            style: TextStyle(
                                              fontSize: 10,
                                              color: Colors.white,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    '${address.address}, ${address.city}, ${address.postalCode}',
                                    style: TextStyle(
                                      fontSize: 14,
                                      
                                      color: isSelected
                                          ? mainColor
                                          : Colors.grey[600],
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    address.phone,
                                    style: TextStyle(
                                      fontSize: 14,
                                      
                                      color: isSelected
                                          ? mainColor
                                          : Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (isSelected)
                              Icon(
                                Icons.check_circle,
                                color: mainColor,
                                size: 24,
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 15,
                      offset: Offset(0, -6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              final authProvider = Provider.of<AuthProvider>(
                                  context,
                                  listen: false);
                              final deliveryProvider =
                                  Provider.of<DeliveryProvider>(context,
                                      listen: false);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      AddDeliveryAddressPage(),
                                ),
                              ).then((_) {
                                // Refresh addresses after returning from add page
                                if (mounted) {
                                  if (authProvider.isAuthenticated &&
                                      authProvider.user != null) {
                                    deliveryProvider.loadDeliveryAddresses(
                                        authProvider.user!.uid);
                                  }
                                }
                              });
                            },
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: mainColor),
                              padding: EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: Text(
                              'Tambah Alamat Baru',
                              style: TextStyle(
                                color: mainColor,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: selectedAddress != null
                                ? _continueToPayment
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: selectedAddress != null
                                  ? mainColor
                                  : Colors.grey,
                              padding: EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              elevation: 6,
                            ),
                            child: Text(
                              'Lanjutkan',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _continueToPayment() {
    if (selectedAddress != null && mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PaymentMethodPage(
            totalAmount: widget.totalAmount,
          ),
        ),
      );
    }
  }
}
