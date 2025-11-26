import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';
import '../providers/providers.dart';
import 'MainScreen.dart';

class BusinessSetupScreen extends StatefulWidget {
  @override
  _BusinessSetupScreenState createState() => _BusinessSetupScreenState();
}

class _BusinessSetupScreenState extends State<BusinessSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  String? namaUsaha;
  String? subNamaUsaha;
  String? alamat;
  String? telp;

  @override
  Widget build(BuildContext context) {
    return Consumer<BusinessProvider>(
      builder: (context, businessProvider, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Kasir Mini Pro'),
          ),
          body: Padding(
            padding: EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      try {
                        await businessProvider.restoreBusiness();
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setBool('business_setup', true);
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (context) => MainScreen()),
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Failed to restore business: $e')),
                        );
                      }
                    },
                    child: Text('Restore'),
                  ),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Nama Usaha'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nama Usaha wajib diisi';
                      }
                      return null;
                    },
                    onSaved: (value) => namaUsaha = value,
                  ),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Sub Nama Usaha'),
                    onSaved: (value) => subNamaUsaha = value,
                  ),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Alamat'),
                    maxLines: 3,
                    onSaved: (value) => alamat = value,
                  ),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Telp'),
                    onSaved: (value) => telp = value,
                  ),
                  if (businessProvider.isLoading)
                    CircularProgressIndicator()
                  else
                    ElevatedButton(
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          _formKey.currentState!.save();
                          try {
                            await businessProvider.setupBusiness(
                              Business(
                                name: namaUsaha!,
                                subName: subNamaUsaha,
                                address: alamat,
                                phone: telp,
                              ),
                            );
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.setBool('business_setup', true);
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(builder: (context) => MainScreen()),
                            );
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Failed to setup business: $e')),
                            );
                          }
                        }
                      },
                      child: Text('Simpan'),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}