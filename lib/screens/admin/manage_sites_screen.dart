import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/admin/sites_admin_provider.dart';
import '../../models/site_touristique.dart';

class ManageSitesScreen extends StatelessWidget {
  const ManageSitesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Sites', style: TextStyle(fontFamily: 'Poppins')),
        backgroundColor: const Color(0xFF006D77),
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFC4A454),
        child: const Icon(Icons.add),
        onPressed: () => _showSiteForm(context, null),
      ),
      body: Consumer<SitesAdminProvider>(
        builder: (context, provider, child) {
          if (provider.sites.isEmpty) {
            return const Center(child: Text("No sites found."));
          }
          return ListView.builder(
            itemCount: provider.sites.length,
            itemBuilder: (context, index) {
              final site = provider.sites[index];
              return ListTile(
                leading: Container(
                  width: 50, height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: AssetImage(site.imagePath.isNotEmpty ? site.imagePath : 'assets/images/GetStarted.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                title: Text(site.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(site.wilaya),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _showSiteForm(context, site),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text('Delete Site?'),
                            actions: [
                              TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                              TextButton(
                                onPressed: () {
                                  provider.deleteSite(site.id);
                                  Navigator.pop(context);
                                },
                                child: const Text('Delete', style: TextStyle(color: Colors.red)),
                              )
                            ],
                          )
                        );
                      },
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

  void _showSiteForm(BuildContext context, SiteTouristique? existingSite) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => SiteFormScreen(site: existingSite)));
  }
}

class SiteFormScreen extends StatefulWidget {
  final SiteTouristique? site;
  const SiteFormScreen({super.key, this.site});

  @override
  State<SiteFormScreen> createState() => _SiteFormScreenState();
}

class _SiteFormScreenState extends State<SiteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameCtrl, _descCtrl, _wilayaCtrl, _imgCtrl, _categoryCtrl, _latCtrl, _lngCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.site?.name ?? '');
    _descCtrl = TextEditingController(text: widget.site?.description ?? '');
    _wilayaCtrl = TextEditingController(text: widget.site?.wilaya ?? '');
    _imgCtrl = TextEditingController(text: widget.site?.imagePath ?? 'assets/images/SecretPlace/AzrouIflane/2.jpg');
    _categoryCtrl = TextEditingController(text: widget.site?.category ?? '');
    _latCtrl = TextEditingController(text: widget.site?.latitude ?? '0.0');
    _lngCtrl = TextEditingController(text: widget.site?.longitude ?? '0.0');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.site == null ? 'Add Site' : 'Edit Site', style: const TextStyle(fontFamily: 'Poppins')),
        backgroundColor: const Color(0xFF006D77),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildField(_nameCtrl, 'Site Name'),
              _buildField(_descCtrl, 'Description', maxLines: 3),
              _buildField(_wilayaCtrl, 'Wilaya'),
              _buildField(_categoryCtrl, 'Category (e.g. Nature, History)'),
              _buildField(_imgCtrl, 'Image Asset Path (e.g. assets/images/...)'),
              Row(
                children: [
                  Expanded(child: _buildField(_latCtrl, 'Latitude')),
                  const SizedBox(width: 10),
                  Expanded(child: _buildField(_lngCtrl, 'Longitude')),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final provider = Provider.of<SitesAdminProvider>(context, listen: false);
                    final newSite = SiteTouristique(
                      id: widget.site?.id ?? '',
                      name: _nameCtrl.text,
                      wilayaId: widget.site?.wilayaId ?? '1',
                      imagePath: _imgCtrl.text,
                      images: widget.site?.images ?? [_imgCtrl.text],
                      rating: widget.site?.rating ?? 0.0,
                      reviewsCount: widget.site?.reviewsCount ?? 0,
                      points: widget.site?.points ?? 0,
                      wilaya: _wilayaCtrl.text,
                      region: widget.site?.region ?? 'Unknown',
                      price: widget.site?.price ?? 'Free',
                      longitude: _lngCtrl.text,
                      latitude: _latCtrl.text,
                      category: _categoryCtrl.text,
                      requiredPoints: widget.site?.requiredPoints ?? 0,
                      isSecret: widget.site?.isSecret ?? false,
                      yearOfCreation: widget.site?.yearOfCreation ?? '2026',
                      description: _descCtrl.text,
                      architecture: widget.site?.architecture ?? '',
                      whyVisit: widget.site?.whyVisit ?? '',
                    );
                    
                    if (widget.site == null) {
                      provider.addSite(newSite);
                    } else {
                      provider.updateSite(newSite);
                    }
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC4A454)),
                child: const Text('Save', style: TextStyle(color: Colors.white)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController controller, String label, {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) => value == null || value.isEmpty ? 'Required' : null,
      ),
    );
  }
}
