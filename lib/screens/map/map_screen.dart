import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import '../../models/site_touristique.dart';
import '../../services/map_service.dart';
import '../../widgets/app_header.dart';
import '../favorites/favorites_screen.dart';
import '../home/site_detail_screen.dart';

class MapScreen extends StatefulWidget {
  final VoidCallback? onBack;
  const MapScreen({super.key, this.onBack});
  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> with TickerProviderStateMixin {
  // ── constants ──────────────────────────────────────────────────────────
  static const _teal = Color(0xFF006D77);
  static const _gold = Color(0xFFC4A454);
  static const _blue = Color(0xFF2196F3);
  static const _algCenter = LatLng(28.0339, 1.6596);

  // ── services / controllers ─────────────────────────────────────────────
  final _mapCtrl = MapController();
  final _mapSvc = MapService();
  final _searchCtrl = TextEditingController();

  // ── data ───────────────────────────────────────────────────────────────
  List<SiteTouristique> _allSites = [];
  List<SiteTouristique> _filtered = [];
  List<SiteTouristique> _carousel = [];
  SiteTouristique? _selected;

  // ── state flags ────────────────────────────────────────────────────────
  LatLng? _userLatLng;
  bool _locDenied = false;
  bool _cardVisible = false;
  String _tileUrl = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';
  String _tileLabel = 'Standard';
  LatLng _mapCenter = _algCenter;
  double _zoom = 6;
  final Set<String> _activeCategories = {'All'};

  // ── animation ──────────────────────────────────────────────────────────
  late AnimationController _pulseCtrl;
  late Animation<double> _pulseAnim;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
    _pulseAnim = Tween(begin: 0.0, end: 1.0).animate(_pulseCtrl);
    _loadSites();
    _requestLocation();
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _searchCtrl.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  // ── data loading ───────────────────────────────────────────────────────
  void _loadSites() {
    final sites = _mapSvc.getAllSites();
    setState(() {
      _allSites = sites;
      _filtered = sites;
      _carousel = _mapSvc.sortSitesByDistance(sites, _mapCenter);
    });
  }

  void _onSearch(String q) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      final searched = _mapSvc.filterSitesBySearch(_allSites, q);
      final cat = _activeCategories.contains('All') ? 'All' : _activeCategories.first;
      setState(() {
        _filtered = _mapSvc.filterSitesByCategory(searched, cat);
        _carousel = _mapSvc.sortSitesByDistance(_filtered, _mapCenter);
      });
    });
  }

  void _applyCategory(String cat) {
    setState(() {
      _activeCategories.clear();
      _activeCategories.add(cat);
      final q = _searchCtrl.text;
      final searched = _mapSvc.filterSitesBySearch(_allSites, q);
      _filtered = _mapSvc.filterSitesByCategory(searched, cat);
      _carousel = _mapSvc.sortSitesByDistance(_filtered, _mapCenter);
    });
  }

  // ── location ───────────────────────────────────────────────────────────
  Future<void> _requestLocation() async {
    final svc = await Geolocator.isLocationServiceEnabled();
    if (!svc) { setState(() => _locDenied = true); return; }
    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      perm = await Geolocator.requestPermission();
    }
    if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) {
      setState(() => _locDenied = true);
      return;
    }
    final pos = await Geolocator.getCurrentPosition();
    setState(() => _userLatLng = LatLng(pos.latitude, pos.longitude));
  }

  void _centerOnUser() {
    if (_userLatLng != null) {
      _mapCtrl.move(_userLatLng!, 15);
    } else {
      _requestLocation();
    }
  }

  // ── map helpers ────────────────────────────────────────────────────────
  void _jumpRegion(String r) {
    final center = _mapSvc.getRegionCenter(r);
    final z = r == 'South' ? 7.0 : 8.0;
    _mapCtrl.move(center, z);
  }

  void _selectSite(SiteTouristique site) {
    final ll = _mapSvc.siteLatLng(site);
    if (ll != null) _mapCtrl.move(ll, 14);
    setState(() { _selected = site; _cardVisible = true; });
  }

  void _dismissCard() => setState(() { _cardVisible = false; _selected = null; });

  // ── coordinate parsing ─────────────────────────────────────────────────
  List<Marker> _buildSiteMarkers() {
    return _filtered.map((site) {
      final ll = _mapSvc.siteLatLng(site);
      if (ll == null) return null;
      return Marker(
        point: ll,
        width: 44,
        height: 44,
        child: GestureDetector(
          onTap: () => _selectSite(site),
          child: Container(
            decoration: BoxDecoration(
              color: _gold,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Colors.black38, blurRadius: 4, offset: const Offset(0, 2))],
            ),
            child: const Icon(Icons.location_pin, color: Colors.white, size: 22),
          ),
        ),
      );
    }).whereType<Marker>().toList();
  }

  List<Marker> _buildUserMarker() {
    if (_userLatLng == null) return [];
    return [
      Marker(
        point: _userLatLng!,
        width: 60,
        height: 60,
        child: AnimatedBuilder(
          animation: _pulseAnim,
          builder: (context, child) => Stack(alignment: Alignment.center, children: [
            _pulse(50, _pulseAnim.value * 0.6, _blue),
            _pulse(36, max(0, _pulseAnim.value - 0.3) * 0.8, _blue),
            Container(
              width: 18, height: 18,
              decoration: BoxDecoration(
                color: _blue, shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
              ),
            ),
          ]),
        ),
      ),
    ];
  }

  Widget _pulse(double size, double opacity, Color color) => Container(
    width: size, height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: color.withValues(alpha: opacity.clamp(0.0, 1.0)),
    ),
  );

  // ──────────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(children: [
        AppHeader(onBackPressed: widget.onBack),
        _subHeader(),
        Expanded(child: Stack(children: [
          _buildMap(),
          _searchBar(),
          _regionButtons(),
          _zoomControls(),
          _layerButton(),
          if (_locDenied) _locationBanner(),
          _buildInfoCard(),
          _buildCarousel(),
        ])),
      ]),
    );
  }

  Widget _subHeader() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      IconButton(
        icon: const Icon(Icons.favorite_border, color: _teal, size: 26),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FavoritesScreen())),
      ),
      const Text('M A P', style: TextStyle(fontFamily: 'Poppins', fontSize: 20, fontWeight: FontWeight.bold, color: _teal, letterSpacing: 2)),
      IconButton(
        icon: const Icon(Icons.notifications_none, color: _teal, size: 26),
        onPressed: () {},
      ),
    ]),
  );

  Widget _buildMap() => FlutterMap(
    mapController: _mapCtrl,
    options: MapOptions(
      initialCenter: _algCenter,
      initialZoom: 6,
      onMapEvent: (e) {
        if (e is MapEventMoveEnd) {
          setState(() {
            _mapCenter = e.camera.center;
            _carousel = _mapSvc.sortSitesByDistance(_filtered, _mapCenter);
          });
        }
      },
    ),
    children: [
      TileLayer(urlTemplate: _tileUrl, userAgentPackageName: 'com.example.marhaba_flutter'),
      MarkerLayer(markers: _buildSiteMarkers()),
      MarkerLayer(markers: _buildUserMarker()),
    ],
  );

  Widget _searchBar() => Positioned(
    top: 16, left: 12, right: 12,
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
        height: 52,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Row(children: [
          const SizedBox(width: 14),
          const Icon(Icons.search, color: Colors.grey, size: 22),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _searchCtrl,
              onChanged: _onSearch,
              style: const TextStyle(fontFamily: 'Poppins', fontSize: 14),
              decoration: const InputDecoration(
                hintText: 'Search places...',
                hintStyle: TextStyle(color: Colors.grey, fontFamily: 'Poppins', fontSize: 14),
                border: InputBorder.none,
              ),
            ),
          ),
          GestureDetector(
            onTap: _showFilterSheet,
            child: Container(
              width: 46, height: 46,
              margin: const EdgeInsets.only(right: 3),
              decoration: const BoxDecoration(color: Color(0xFF007BFF), shape: BoxShape.circle),
              child: const Icon(Icons.tune, color: Colors.white, size: 20),
            ),
          ),
        ]),
      ),
      const SizedBox(height: 6),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(12)),
        child: Text('${_filtered.length} sites found', style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, color: _teal, fontWeight: FontWeight.w600)),
      ),
    ]),
  );

  Widget _regionButtons() => Positioned(
    left: 12, top: 0, bottom: 0,
    child: Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        for (final r in ['N', 'S', 'E', 'W']) ...[
          _regionBtn(r),
          const SizedBox(height: 8),
        ],
      ]),
    ),
  );

  Widget _regionBtn(String label) => GestureDetector(
    onTap: () => _jumpRegion({'N': 'North', 'S': 'South', 'E': 'East', 'W': 'West'}[label]!),
    child: Container(
      width: 38, height: 38,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.88),
        shape: BoxShape.circle,
        border: Border.all(color: _teal, width: 1.5),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Center(child: Text(label, style: const TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: _teal, fontSize: 13))),
    ),
  );

  Widget _zoomControls() => Positioned(
    right: 12, top: 0, bottom: 0,
    child: Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        _zoomBtn(Icons.add, () { _zoom = (_zoom + 1).clamp(1, 18); _mapCtrl.move(_mapCenter, _zoom); }),
        const SizedBox(height: 8),
        _zoomBtn(Icons.remove, () { _zoom = (_zoom - 1).clamp(1, 18); _mapCtrl.move(_mapCenter, _zoom); }),
        const SizedBox(height: 16),
        _myLocationBtn(),
      ]),
    ),
  );

  Widget _zoomBtn(IconData icon, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: 44, height: 44,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6)],
      ),
      child: Icon(icon, color: _teal, size: 22),
    ),
  );

  Widget _myLocationBtn() => GestureDetector(
    onTap: _centerOnUser,
    child: Container(
      width: 48, height: 48,
      decoration: const BoxDecoration(color: _blue, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)]),
      child: const Icon(Icons.my_location, color: Colors.white, size: 24),
    ),
  );

  Widget _layerButton() => Positioned(
    top: 84, left: 12,
    child: GestureDetector(
      onTap: _showLayerSheet,
      child: Container(
        width: 44, height: 44,
        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)]),
        child: const Icon(Icons.layers, color: _teal, size: 22),
      ),
    ),
  );

  Widget _locationBanner() => Positioned(
    top: 78, left: 12, right: 12,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(color: Colors.orange.shade100, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.orange)),
      child: Row(children: [
        const Icon(Icons.location_off, color: Colors.orange, size: 18),
        const SizedBox(width: 8),
        const Expanded(child: Text('Location permission required', style: TextStyle(fontFamily: 'Poppins', fontSize: 12, color: Colors.deepOrange))),
        TextButton(
          onPressed: Geolocator.openAppSettings,
          child: const Text('Settings', style: TextStyle(fontFamily: 'Poppins', fontSize: 12, color: Colors.deepOrange, fontWeight: FontWeight.bold)),
        ),
      ]),
    ),
  );

  Widget _buildInfoCard() {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      bottom: _cardVisible ? 130 : -200,
      left: 0, right: 0,
      child: _cardVisible && _selected != null
          ? GestureDetector(
              onVerticalDragEnd: (d) { if (d.primaryVelocity! > 200) _dismissCard(); },
              child: _infoCardContent(_selected!),
            )
          : const SizedBox.shrink(),
    );
  }

  Widget _infoCardContent(SiteTouristique site) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 12),
    padding: const EdgeInsets.all(14),
    height: 160,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 16, offset: const Offset(0, -4))],
    ),
    child: Stack(children: [
      Row(children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(site.imagePath, width: 90, height: 110, fit: BoxFit.cover,
            errorBuilder: (ctx, err, stack) => Container(width: 90, height: 110, color: Colors.grey.shade200, child: const Icon(Icons.image, color: Colors.grey)),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(site.name.trim(), style: const TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, fontSize: 15, color: _teal), maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 4),
          Row(children: [
            const Icon(Icons.location_on_outlined, size: 13, color: Colors.grey),
            const SizedBox(width: 2),
            Flexible(child: Text(site.wilaya, style: const TextStyle(fontFamily: 'Poppins', color: Colors.grey, fontSize: 12), overflow: TextOverflow.ellipsis)),
          ]),
          const SizedBox(height: 6),
          Row(children: [
            ...List.generate(5, (i) => Icon(i < site.rating.floor() ? Icons.star : Icons.star_border, color: const Color(0xFFFFD700), size: 14)),
            const SizedBox(width: 4),
            Text('${site.rating}', style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, color: Colors.grey)),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(color: _teal.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
              child: Text('${site.points}pts', style: const TextStyle(fontFamily: 'Poppins', fontSize: 10, color: _teal, fontWeight: FontWeight.bold)),
            ),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(
              child: GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SiteDetailScreen(site: site))),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  decoration: BoxDecoration(color: _teal, borderRadius: BorderRadius.circular(10)),
                  child: const Text('View Details', textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Poppins', color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  final ll = _mapSvc.siteLatLng(site);
                  if (ll == null) return;
                  final origin = _userLatLng ?? _mapCenter;
                  await _mapSvc.openMapsNavigation(origin, ll);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  decoration: BoxDecoration(border: Border.all(color: _gold, width: 1.5), borderRadius: BorderRadius.circular(10)),
                  child: const Text('Directions', textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Poppins', color: _gold, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ]),
        ])),
      ]),
      Positioned(
        top: 0, right: 0,
        child: GestureDetector(
          onTap: _dismissCard,
          child: const Icon(Icons.close, color: Colors.grey, size: 20),
        ),
      ),
    ]),
  );

  Widget _buildCarousel() => Positioned(
    bottom: 0, left: 0, right: 0,
    child: SizedBox(
      height: 125,
      child: _carousel.isEmpty
          ? const SizedBox.shrink()
          : ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              itemCount: _carousel.length,
              itemBuilder: (_, i) {
                final site = _carousel[i];
                return GestureDetector(
                  onTap: () => _selectSite(site),
                  child: Container(
                    width: 130,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6)],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Stack(fit: StackFit.expand, children: [
                        Image.asset(site.imagePath, fit: BoxFit.cover,
                          errorBuilder: (context, error, stack) => Container(color: Colors.grey.shade300, child: const Icon(Icons.image))),
                        Container(decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [Colors.black87, Colors.transparent]))),
                        Positioned(
                          bottom: 8, left: 8, right: 8,
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                            Text(site.name.trim(), style: const TextStyle(color: Colors.white, fontFamily: 'Poppins', fontSize: 11, fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
                            Text(site.wilaya, style: const TextStyle(color: Colors.white70, fontFamily: 'Poppins', fontSize: 9), maxLines: 1, overflow: TextOverflow.ellipsis),
                          ]),
                        ),
                      ]),
                    ),
                  ),
                );
              },
            ),
    ),
  );

  // ── bottom sheets ──────────────────────────────────────────────────────
  void _showFilterSheet() {
    final cats = ['All', 'Historical Monument', 'Beach', 'Natural Site', 'Park', 'Religious Site', 'Museum', 'Mountain', 'Desert', 'Oasis'];
    String sel = _activeCategories.first;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (sheetCtx) => StatefulBuilder(
        builder: (ctx, setSt) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Filter by Category', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, fontSize: 16, color: _teal)),
            const SizedBox(height: 12),
            ...cats.map((c) => ListTile(
              leading: Icon(sel == c ? Icons.radio_button_checked : Icons.radio_button_unchecked, color: sel == c ? _teal : Colors.grey, size: 20),
              title: Text(c, style: const TextStyle(fontFamily: 'Poppins', fontSize: 14)),
              contentPadding: EdgeInsets.zero,
              dense: true,
              onTap: () => setSt(() => sel = c),
            )),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: _teal, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                onPressed: () { Navigator.pop(context); _applyCategory(sel); },
                child: const Text('Apply Filters', style: TextStyle(fontFamily: 'Poppins', color: Colors.white)),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  void _showLayerSheet() {
    final layers = [
      ('Standard', 'https://tile.openstreetmap.org/{z}/{x}/{y}.png'),
      ('Satellite', 'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}'),
      ('Terrain', 'https://tile.opentopomap.org/{z}/{y}/{x}.png'),
    ];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (sheetCtx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Map Layer', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, fontSize: 16, color: _teal)),
          const SizedBox(height: 12),
          ...layers.map((l) => ListTile(
            leading: Icon(_tileLabel == l.$1 ? Icons.check_circle : Icons.radio_button_unchecked, color: _tileLabel == l.$1 ? _teal : Colors.grey),
            title: Text(l.$1, style: const TextStyle(fontFamily: 'Poppins', fontSize: 14)),
            contentPadding: EdgeInsets.zero,
            dense: true,
            onTap: () {
              setState(() { _tileUrl = l.$2; _tileLabel = l.$1; });
              Navigator.pop(context);
            },
          )),
        ]),
      ),
    );
  }
}
