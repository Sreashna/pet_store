import 'package:flutter/material.dart';
import 'package:pet_store/views/payment_detils_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DeliveryDetailsScreen extends StatefulWidget {
  final String productName;
  final double price;
  final String imageUrl;

  const DeliveryDetailsScreen({
    super.key,
    required this.productName,
    required this.price,
    required this.imageUrl,
  });

  @override
  State<DeliveryDetailsScreen> createState() => _DeliveryDetailsScreenState();
}

class _DeliveryDetailsScreenState extends State<DeliveryDetailsScreen> {
  List<Map<String, dynamic>> addressList = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAddresses();
  }

  // ✅ Load addresses from SharedPreferences
  Future<void> _loadAddresses() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? addressesJson = prefs.getString('addresses');

      if (addressesJson != null && addressesJson.isNotEmpty) {
        final List<dynamic> addressesList = _parseAddressesJson(addressesJson);
        setState(() {
          addressList = addressesList.map((item) => Map<String, dynamic>.from(item)).toList();
        });
      }
    } catch (e) {
      print('Error loading addresses: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // ✅ Parse addresses JSON
  List<dynamic> _parseAddressesJson(String jsonString) {
    try {
      // Simple JSON parsing for addresses stored as string
      // Format: [{"id":1,"name":"Name","address":"Address","phone":"Phone"},...]
      final cleanedJson = jsonString.replaceAll('\n', '').trim();
      if (cleanedJson.startsWith('[') && cleanedJson.endsWith(']')) {
        final List<dynamic> parsedList = [];
        final content = cleanedJson.substring(1, cleanedJson.length - 1);
        final items = content.split('},{');

        for (int i = 0; i < items.length; i++) {
          String item = items[i];
          if (i == 0) item = '$item}';
          else if (i == items.length - 1) item = '{$item';
          else item = '{$item}';

          final Map<String, dynamic> addressMap = {};
          final pairs = item.replaceAll('{', '').replaceAll('}', '').split(',');

          for (final pair in pairs) {
            final keyValue = pair.split(':');
            if (keyValue.length == 2) {
              String key = keyValue[0].trim().replaceAll('"', '');
              String value = keyValue[1].trim().replaceAll('"', '');
              addressMap[key] = value;
            }
          }
          parsedList.add(addressMap);
        }
        return parsedList;
      }
    } catch (e) {
      print('Error parsing JSON: $e');
    }
    return [];
  }

  // ✅ Convert addresses to JSON string
  String _convertAddressesToJson() {
    final jsonString = addressList.map((address) {
      return '{"id":${address['id']},"name":"${address['name']}","address":"${address['address']}","phone":"${address['phone']}"}';
    }).toList().join(',');
    return '[$jsonString]';
  }

  // ✅ Save addresses to SharedPreferences
  Future<void> _saveAddresses() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (addressList.isEmpty) {
        await prefs.remove('addresses');
      } else {
        await prefs.setString('addresses', _convertAddressesToJson());
      }
    } catch (e) {
      print('Error saving addresses: $e');
      rethrow;
    }
  }

  // ✅ Add new address
  Future<void> _addAddressToDatabase(String name, String address, String phone) async {
    try {
      final newAddress = {
        'id': DateTime.now().millisecondsSinceEpoch, // Unique ID based on timestamp
        'name': name,
        'address': address,
        'phone': phone,
      };

      setState(() {
        addressList.insert(0, newAddress); // Add to beginning of list
      });

      await _saveAddresses();
    } catch (e) {
      print('Error adding address: $e');
      rethrow;
    }
  }

  // ✅ Update address
  Future<void> _updateAddressInDatabase(
      int id, String name, String address, String phone) async {
    try {
      final index = addressList.indexWhere((addr) => addr['id'] == id);
      if (index != -1) {
        setState(() {
          addressList[index] = {
            'id': id,
            'name': name,
            'address': address,
            'phone': phone,
          };
        });
        await _saveAddresses();
      }
    } catch (e) {
      print('Error updating address: $e');
      rethrow;
    }
  }

  // ✅ Delete address
  Future<void> _removeAddress(int id) async {
    try {
      setState(() {
        addressList.removeWhere((addr) => addr['id'] == id);
      });

      await _saveAddresses();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Address Removed!")),
        );
      }
    } catch (e) {
      print('Error removing address: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Error removing address!")),
        );
      }
    }
  }

  // ✅ Add address dialog
  void _showAddAddressDialog() {
    final nameController = TextEditingController();
    final addressController = TextEditingController();
    final phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text("Add New Address"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: "Name",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: addressController,
                  decoration: const InputDecoration(
                    labelText: "Address",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: phoneController,
                  decoration: const InputDecoration(
                    labelText: "Phone",
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.phone,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                if (nameController.text.isNotEmpty &&
                    addressController.text.isNotEmpty &&
                    phoneController.text.isNotEmpty) {
                  try {
                    await _addAddressToDatabase(
                      nameController.text,
                      addressController.text,
                      phoneController.text,
                    );

                    if (dialogContext.mounted) {
                      Navigator.of(dialogContext).pop();
                    }

                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Address Added!")),
                      );
                    }
                  } catch (e) {
                    if (dialogContext.mounted) {
                      ScaffoldMessenger.of(dialogContext).showSnackBar(
                        const SnackBar(content: Text("Error adding address!")),
                      );
                    }
                  }
                } else {
                  if (dialogContext.mounted) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      const SnackBar(content: Text("Please fill all fields!")),
                    );
                  }
                }
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  // ✅ Edit address dialog
  void _showEditDialog(int index) {
    final addr = addressList[index];
    final nameController = TextEditingController(text: addr['name']?.toString() ?? '');
    final addressController = TextEditingController(text: addr['address']?.toString() ?? '');
    final phoneController = TextEditingController(text: addr['phone']?.toString() ?? '');

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text("Edit Address"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: "Name",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: addressController,
                  decoration: const InputDecoration(
                    labelText: "Address",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: phoneController,
                  decoration: const InputDecoration(
                    labelText: "Phone",
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.phone,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                if (nameController.text.isNotEmpty &&
                    addressController.text.isNotEmpty &&
                    phoneController.text.isNotEmpty) {
                  try {
                    await _updateAddressInDatabase(
                      addr['id'],
                      nameController.text,
                      addressController.text,
                      phoneController.text,
                    );

                    if (dialogContext.mounted) {
                      Navigator.of(dialogContext).pop();
                    }

                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Address Updated!")),
                      );
                    }
                  } catch (e) {
                    if (dialogContext.mounted) {
                      ScaffoldMessenger.of(dialogContext).showSnackBar(
                        const SnackBar(content: Text("Error updating address!")),
                      );
                    }
                  }
                } else {
                  if (dialogContext.mounted) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      const SnackBar(content: Text("Please fill all fields!")),
                    );
                  }
                }
              },
              child: const Text("Update"),
            ),
          ],
        );
      },
    );
  }

  // ✅ Address card
  Widget _addressCard(Map<String, dynamic> addr, int index) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              addr['name']?.toString() ?? 'No Name',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            Text(addr['address']?.toString() ?? 'No Address'),
            const SizedBox(height: 2),
            Text('Phone: ${addr['phone']?.toString() ?? 'No Phone'}'),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => _showEditDialog(index),
                  child: const Text("EDIT"),
                ),
                const SizedBox(width: 8),
                TextButton(
                  onPressed: () => _removeAddress(addr['id']),
                  child: const Text(
                    "REMOVE",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ✅ Expected delivery card
  Widget _expectedDeliveryCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                widget.imageUrl,
                height: 60,
                width: 60,
                fit: BoxFit.cover,
                errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
                  return Container(
                    height: 60,
                    width: 60,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image, color: Colors.grey),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.productName,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Delivery by: ${_calculateDeliveryDate()}",
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              "₹${widget.price.toStringAsFixed(2)}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  String _calculateDeliveryDate() {
    final now = DateTime.now();
    final deliveryDate = now.add(const Duration(days: 7));
    return "${deliveryDate.day} ${_getMonthName(deliveryDate.month)}, ${deliveryDate.year}";
  }

  String _getMonthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Delivery Details"),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: addressList.isEmpty
                  ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on, size: 64, color: Colors.grey),
                    SizedBox(height: 16),
                    Text(
                      "No addresses yet.\nTap below to add one.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              )
                  : ListView(
                children: [
                  ...List.generate(
                    addressList.length,
                        (index) => _addressCard(addressList[index], index),
                  ),
                  const SizedBox(height: 16),
                  _expectedDeliveryCard(),
                ],
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: _showAddAddressDialog,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Add New Address"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: addressList.isEmpty
                  ? null
                  : () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) => PaymentDetailsScreen(
                      productName: widget.productName,
                      price: widget.price,
                      imageUrl: widget.imageUrl,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text(
                "Go To Payment",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}