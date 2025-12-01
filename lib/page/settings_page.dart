// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:kenz_cake/core/color.dart';
import 'package:kenz_cake/providers/auth_provider.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => SettingsPageState();
}

class SettingsPageState extends State<SettingsPage> {
  // State variables
  bool notificationsEnabled = true;
  String privacy = 'Friends Only';
  String language = 'English';
  String deliveryAddress = '';
  String paymentMethod = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Pengaturan',
          style: TextStyle(color: mainColor),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: mainColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Section
            Consumer<AuthProvider>(
              builder: (context, authProvider, child) {
                final user = authProvider.user;
                return Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: mainColor,
                                width: 3,
                              ),
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/kosong.jpg',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: mainColor,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.edit,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      Text(
                        user?.displayName ?? 'User',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        user?.email ?? 'No Email',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 24),

            // Settings Options
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildSettingTile(
                    icon: Icons.notifications_outlined,
                    title: 'Notifications',
                    trailing: Switch(
                      value: notificationsEnabled,
                      onChanged: (value) {
                        setState(() {
                          notificationsEnabled = value;
                        });
                      },
                      activeThumbColor: mainColor,
                    ),
                  ),
                  _buildDivider(),
                  _buildSettingTile(
                    icon: Icons.lock_outline,
                    title: 'Privacy',
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              PrivacyEditPage(currentPrivacy: privacy),
                        ),
                      );
                      if (result != null) {
                        setState(() {
                          privacy = result;
                        });
                      }
                    },
                  ),
                  _buildDivider(),
                  _buildSettingTile(
                    icon: Icons.language,
                    title: 'Language',
                    subtitle: language,
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              LanguageSelectPage(currentLanguage: language),
                        ),
                      );
                      if (result != null) {
                        setState(() {
                          language = result;
                        });
                      }
                    },
                  ),
                  _buildDivider(),
                  _buildSettingTile(
                    icon: Icons.location_on_outlined,
                    title: 'Delivery Address',
                    subtitle:
                        deliveryAddress.isNotEmpty ? deliveryAddress : null,
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DeliveryAddressPage(
                              currentAddress: deliveryAddress),
                        ),
                      );
                      if (result != null) {
                        setState(() {
                          deliveryAddress = result;
                        });
                      }
                    },
                  ),
                  _buildDivider(),
                  _buildSettingTile(
                    icon: Icons.payment,
                    title: 'Payment Methods',
                    subtitle: paymentMethod.isNotEmpty ? paymentMethod : null,
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              PaymentMethodsPage(currentPayment: paymentMethod),
                        ),
                      );
                      if (result != null) {
                        setState(() {
                          paymentMethod = result;
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),

            // Support Section
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildSettingTile(
                    icon: Icons.help_outline,
                    title: 'Help & Support',
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => HelpSupportPage(),
                        ),
                      );
                    },
                  ),
                  _buildDivider(),
                  _buildSettingTile(
                    icon: Icons.info_outline,
                    title: 'About Us',
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AboutUsPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),

            // Single Logout Button at the Bottom
            ElevatedButton(
              onPressed: () async {
                final authProvider =
                    Provider.of<AuthProvider>(context, listen: false);
                await authProvider.signOut();
                if (!mounted) return;
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Text(
                'Logout',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: mainColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.white),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: TextStyle(color: Colors.grey[600]),
            )
          : null,
      trailing: trailing,
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      indent: 70,
      endIndent: 20,
    );
  }
}

// ===== Privacy Edit Page =====
class PrivacyEditPage extends StatefulWidget {
  final String currentPrivacy;
  const PrivacyEditPage({super.key, required this.currentPrivacy});

  @override
  PrivacyEditPageState createState() => PrivacyEditPageState();
}

class PrivacyEditPageState extends State<PrivacyEditPage> {
  final _formKey = GlobalKey<FormState>();
  late String selectedPrivacy;

  final List<String> privacyOptions = [
    'Public',
    'Friends Only',
    'Only Me',
  ];

  @override
  void initState() {
    super.initState();
    selectedPrivacy = widget.currentPrivacy;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Privacy'),
        backgroundColor: mainColor,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Privacy Setting',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: selectedPrivacy,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                ),
                items: privacyOptions
                    .map(
                      (privacy) => DropdownMenuItem(
                        value: privacy,
                        child: Text(privacy),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    selectedPrivacy = val!;
                  });
                },
                validator: (val) =>
                    val == null || val.isEmpty ? 'Please select privacy' : null,
              ),
              Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pop(context, selectedPrivacy);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainColor,
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'Save',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== Language Select Page =====
class LanguageSelectPage extends StatefulWidget {
  final String currentLanguage;
  const LanguageSelectPage({super.key, required this.currentLanguage});

  @override
  LanguageSelectPageState createState() => LanguageSelectPageState();
}

class LanguageSelectPageState extends State<LanguageSelectPage> {
  late String selectedLanguage;

  final List<String> languages = [
    'English',
    'Spanish',
    'French',
    'German',
    'Indonesian',
  ];

  @override
  void initState() {
    super.initState();
    selectedLanguage = widget.currentLanguage;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Select Language'),
        backgroundColor: mainColor,
      ),
      body: ListView.builder(
        itemCount: languages.length,
        itemBuilder: (context, index) {
          final lang = languages[index];
          return RadioListTile<String>(
            title: Text(lang),
            value: lang,
            groupValue: selectedLanguage,
            onChanged: (val) {
              setState(() {
                selectedLanguage = val!;
              });
            },
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context, selectedLanguage);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: mainColor,
            minimumSize: Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            'Save',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}

// ===== Delivery Address Page =====
class DeliveryAddressPage extends StatefulWidget {
  final String currentAddress;
  const DeliveryAddressPage({super.key, required this.currentAddress});

  @override
  DeliveryAddressPageState createState() => DeliveryAddressPageState();
}

class DeliveryAddressPageState extends State<DeliveryAddressPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController addressController;

  @override
  void initState() {
    super.initState();
    addressController = TextEditingController(text: widget.currentAddress);
  }

  @override
  void dispose() {
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Delivery Address'),
        backgroundColor: mainColor,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: addressController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'Full Address',
                  border: OutlineInputBorder(),
                  hintText: 'Enter your delivery address',
                ),
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Please enter your address';
                  }
                  return null;
                },
              ),
              Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pop(context, addressController.text.trim());
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainColor,
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'Save',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== Payment Methods Page =====
class PaymentMethodsPage extends StatefulWidget {
  final String currentPayment;
  const PaymentMethodsPage({super.key, required this.currentPayment});

  @override
  PaymentMethodsPageState createState() => PaymentMethodsPageState();
}

class PaymentMethodsPageState extends State<PaymentMethodsPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController cardNumberController;
  late TextEditingController cardHolderController;
  late TextEditingController expiryDateController;
  late TextEditingController cvvController;

  @override
  void initState() {
    super.initState();
    // For simplicity, we store paymentMethod as a single string in SettingsPage.
    // Here you can improve to parse if you want.
    cardNumberController = TextEditingController();
    cardHolderController = TextEditingController();
    expiryDateController = TextEditingController();
    cvvController = TextEditingController();

    if (widget.currentPayment.isNotEmpty) {
      // A simple parse example (assuming format "Number - Holder - Expiry")
      final parts = widget.currentPayment.split('|');
      if (parts.length == 4) {
        cardNumberController.text = parts[0];
        cardHolderController.text = parts[1];
        expiryDateController.text = parts[2];
        cvvController.text = parts[3];
      }
    }
  }

  @override
  void dispose() {
    cardNumberController.dispose();
    cardHolderController.dispose();
    expiryDateController.dispose();
    cvvController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Payment Methods'),
        backgroundColor: mainColor,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: cardNumberController,
                decoration: InputDecoration(
                  labelText: 'Card Number',
                  border: OutlineInputBorder(),
                  hintText: '1234 5678 9012 3456',
                ),
                keyboardType: TextInputType.number,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Please enter card number';
                  }
                  if (val.trim().length < 16) {
                    return 'Card number must be at least 16 digits';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: cardHolderController,
                decoration: InputDecoration(
                  labelText: 'Card Holder Name',
                  border: OutlineInputBorder(),
                ),
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Please enter card holder name';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: expiryDateController,
                      decoration: InputDecoration(
                        labelText: 'Expiry Date',
                        border: OutlineInputBorder(),
                        hintText: 'MM/YY',
                      ),
                      keyboardType: TextInputType.datetime,
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return 'Enter expiry date';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: cvvController,
                      decoration: InputDecoration(
                        labelText: 'CVV',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      obscureText: true,
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return 'Enter CVV';
                        }
                        if (val.trim().length != 3) {
                          return 'CVV must be 3 digits';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final paymentString =
                        '${cardNumberController.text.trim()}|${cardHolderController.text.trim()}|${expiryDateController.text.trim()}|${cvvController.text.trim()}';
                    Navigator.pop(context, paymentString);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: mainColor,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'Save',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== Help & Support Page =====
class HelpSupportPage extends StatelessWidget {
  const HelpSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Help & Support'),
        backgroundColor: mainColor,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'For help and support, please contact us at support@sweetdelights.com or call +1234567890.\n\n'
          'You can also visit our FAQ page on our website for common questions and answers.',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}

// ===== About Us Page =====
class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About Us'),
        backgroundColor: mainColor,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'Kenz Cake is your go-to app for delicious sweets and desserts.\n\n'
          'We strive to provide the best quality and service to our customers.\n\n'
          'Version 1.0.0\n© 2025 Kenz Cake.',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
