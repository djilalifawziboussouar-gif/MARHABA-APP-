import 'package:flutter/material.dart';
import '../../models/site_touristique.dart';

class WilayaScreen extends StatelessWidget {
  final String wilayaName;
  final String wilayaId;

  const WilayaScreen({super.key, required this.wilayaName, required this.wilayaId});

  @override
  Widget build(BuildContext context) {
    final List<SiteTouristique> sites = _getSitesForWilaya(wilayaId);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
            decoration: const BoxDecoration(
              color: Color(0xFF7CB342), // Light Green
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Hi, Paul",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Row(
                      children: const [
                        Icon(Icons.stars, color: Colors.yellow, size: 20),
                        SizedBox(width: 4),
                        Text(
                          "100 points",
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const Icon(Icons.list, color: Colors.white, size: 36),
              ],
            ),
          ),
          // Sub-header (Wilaya name)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite_border, color: Color(0xFF006D77)),
                  onPressed: () {},
                ),
                Text(
                  wilayaName.toUpperCase().split('').join(' '),
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF006D77),
                    letterSpacing: 2,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.notifications_none, color: Color(0xFF006D77)),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          // Sites List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: sites.length,
              itemBuilder: (context, index) {
                return _buildSiteCard(sites[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSiteCard(SiteTouristique site) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Image and Title part
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25),
              ),
              image: DecorationImage(
                image: AssetImage(site.imagePath),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.3),
                  BlendMode.darken,
                ),
              ),
            ),
            child: Center(
              child: Text(
                site.name.toUpperCase().split('').join(' '),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
          // Info bar part
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFF006D77), // Dark Teal from image
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.stars, color: Colors.yellow, size: 20),
                    const SizedBox(width: 4),
                    Text(
                      "${site.points} points+",
                      style: const TextStyle(color: Colors.yellow, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.yellow, size: 20),
                    const SizedBox(width: 4),
                    Text(
                      "${site.rating}",
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ],
                ),
                const Icon(Icons.favorite_border, color: Colors.white),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<SiteTouristique> _getSitesForWilaya(String wilayaId) {
    // Mock data for Algiers as an example
    if (wilayaId == '1') { // Algiers
      return [
        SiteTouristique(id: 's1', name: 'Maqam Echahid', wilayaId: '1', imagePath: 'assets/images/maqam.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'Hamma Garden', wilayaId: '1', imagePath: 'assets/images/hamma.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'Casbah', wilayaId: '1', imagePath: 'assets/images/casbah.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Sablettes Park', wilayaId: '1', imagePath: 'assets/images/sablettes.jpg', rating: 4.7, points: 40),
      ];
    }
    if (wilayaId == '2') { // Tipaza
      return [
        SiteTouristique(id: 's1', name: 'Mauretania\nMausoleum', wilayaId: '2', imagePath: 'assets/images/TIPAZA/MauretaniaMausoleum/mauretania1.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'Port of Tipaza', wilayaId: '2', imagePath: 'assets/images/TIPAZA/LePortDeTipaza/port1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'Tipaza Ruins', wilayaId: '2', imagePath: 'assets/images/TIPAZA/LesRuinesRomaines/ruins1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Chenoua Beach', wilayaId: '2', imagePath: 'assets/images/TIPAZA/ChenouaPlage/plage1.jpg', rating: 4.7, points: 40),
      ];
    }
    if (wilayaId == '3') { // Jijel
      return [
        SiteTouristique(id: 's1', name: 'Beni Hammad Fort', wilayaId: '3', imagePath: 'assets/images/JIJEL/BeniHammadFort/hamad1.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'Jijel Lighthouse', wilayaId: '3', imagePath: 'assets/images/JIJEL/GrandPhareDeJijel/jijelphare1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'Taza Park', wilayaId: '3', imagePath: 'assets/images/JIJEL/TazaNationalPark/taza1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Red Beach', wilayaId: '3', imagePath: 'assets/images/JIJEL/RedBeach/red1.jpg', rating: 4.7, points: 40),
      ];
    }
    if (wilayaId == '4') { // Bejaia
      return [
        SiteTouristique(id: 's1', name: 'Monkey Peak', wilayaId: '4', imagePath: 'assets/images/BEJAIA/PicDesSinges/monkey1.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'Kefrida Waterfalls', wilayaId: '4', imagePath: 'assets/images/BEJAIA/CascadesKefrida/kef1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'Bab El Fouka', wilayaId: '4', imagePath: 'assets/images/BEJAIA/BabElFouka/fou1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Casbah Fort', wilayaId: '4', imagePath: 'assets/images/BEJAIA/FortDeLaCasbah/ca1.jpg', rating: 4.7, points: 40),
      ];
    }
    if (wilayaId == '5') { // GHARDAIA
      return [
        SiteTouristique(id: 's1', name: 'Market Square', wilayaId: '5', imagePath: 'assets/images/JIJEL/BeniHammadFort/hamad1.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'Beni Isguen Castle', wilayaId: '5', imagePath: 'assets/images/JIJEL/GrandPhareDeJijel/jijelphare1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'Melika Ksar', wilayaId: '5', imagePath: 'assets/images/JIJEL/TazaNationalPark/taza1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Wahaat al-Nakheel', wilayaId: '5', imagePath: 'assets/images/JIJEL/RedBeach/red1.jpg', rating: 4.7, points: 40),
      ];
    }
    if (wilayaId == '6') { // TAMANRASSET
      return [
        SiteTouristique(id: 's1', name: 'Hoggar Cultural Park', wilayaId: '6', imagePath: 'assets/images/JIJEL/BeniHammadFort/hamad1.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'Thaggarte', wilayaId: '6', imagePath: 'assets/images/JIJEL/GrandPhareDeJijel/jijelphare1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'Assekrem', wilayaId: '6', imagePath: 'assets/images/JIJEL/TazaNationalPark/taza1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Rock Art of Tassili', wilayaId: '6', imagePath: 'assets/images/JIJEL/RedBeach/red1.jpg', rating: 4.7, points: 40),
      ];
    }
    if (wilayaId == '7') { // TIMIMOUN
      return [
        SiteTouristique(id: 's1', name: 'Kasr Aghlad', wilayaId: '7', imagePath: 'assets/images/JIJEL/BeniHammadFort/hamad1.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'The Red Jewel', wilayaId: '7', imagePath: 'assets/images/JIJEL/GrandPhareDeJijel/jijelphare1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'Ighzer', wilayaId: '7', imagePath: 'assets/images/JIJEL/TazaNationalPark/taza1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Ksar Draa', wilayaId: '7', imagePath: 'assets/images/JIJEL/RedBeach/red1.jpg', rating: 4.7, points: 40),
      ];
    }
    if (wilayaId == '8') { // BASHAR
      return [
        SiteTouristique(id: 's1', name: 'Taghit', wilayaId: '8', imagePath: 'assets/images/JIJEL/BeniHammadFort/hamad1.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'Guerouch Lake', wilayaId: '8', imagePath: 'assets/images/JIJEL/GrandPhareDeJijel/jijelphare1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'Kendasa Zaouia', wilayaId: '8', imagePath: 'assets/images/JIJEL/TazaNationalPark/taza1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Ksar of Taghit', wilayaId: '8', imagePath: 'assets/images/JIJEL/RedBeach/red1.jpg', rating: 4.7, points: 40),
      ];
    }
    if (wilayaId == '9') { // CONSTANTINE
      return [
        SiteTouristique(id: 's1', name: 'Emir Abdelkader \nMosque', wilayaId: '9', imagePath: 'assets/images/constontine/emirAbdelkaderMosque/amir1.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'Sidi M\'sid Bridge', wilayaId: '9', imagePath: 'assets/images/constontine/sidiMsid/msid1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'Ahmed Bey Palace', wilayaId: '9', imagePath: 'assets/images/constontine/ahmedBey/bey1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Monument of the \ndead', wilayaId: '9', imagePath: 'assets/images/constontine/monement/mone1.jpg', rating: 4.7, points: 40),
      ];
    }
    if (wilayaId == '10') { // ANNABA
      return [
        SiteTouristique(id: 's1', name: 'Old City', wilayaId: '10', imagePath: 'assets/images/annaba/oldCity/old1.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'Sraydi Beach', wilayaId: '10', imagePath: 'assets/images/annaba/sraydiBeach/sraydi1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'Corniche Annaba', wilayaId: '10', imagePath: 'assets/images/annaba/corniche/cornich1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Hippo Regius', wilayaId: '10', imagePath: 'assets/images/annaba/hippo/hippo1.jpg', rating: 4.7, points: 40),
      ];
    }
    if (wilayaId == '11') { // SETIF
      return [
        SiteTouristique(id: 's1', name: 'Djemila', wilayaId: '11', imagePath: 'assets/images/setif/djemila/djemila1.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'Babor Mountains', wilayaId: '11', imagePath: 'assets/images/setif/babor/babor1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'Oued El Bared', wilayaId: '11', imagePath: 'assets/images/setif/oudElBared/bared1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Amusement Park', wilayaId: '11', imagePath: 'assets/images/setif/amusementPark/amusement1.jpg', rating: 4.7, points: 40),
      ];
    }
    if (wilayaId == '12') { // BATNA
      return [
        SiteTouristique(id: 's1', name: 'Thamugad', wilayaId: '12', imagePath: 'assets/images/batna/thamugad/thamugad1.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'Balconies of Ghoufi', wilayaId: '12', imagePath: 'assets/images/batna/balconiesOfGhoufi/ghoufi1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'Belezma National Park', wilayaId: '12', imagePath: 'assets/images/batna/belezmaNationalPark/park1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Medracen', wilayaId: '12', imagePath: 'assets/images/batna/Medracen/medracen1.jpg', rating: 4.7, points: 40),
      ];
    }
    if (wilayaId == '13') { // ORAN
      return [
        SiteTouristique(id: 's1', name: 'Santa Cruz', wilayaId: '13', imagePath: 'assets/images/oran/santaCruz/santa1.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'Mosque Ben Badis', wilayaId: '13', imagePath: 'assets/images/oran/mosqueeBenBadis/badis1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'Place D\'arme', wilayaId: '13', imagePath: 'assets/images/oran/placeDarme/place1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Theatre Oran', wilayaId: '13', imagePath: 'assets/images/oran/theatreOran/theatre1.jpg', rating: 4.7, points: 40),
      ];
    }
    if (wilayaId == '14') { // TLEMCEN
      return [
        SiteTouristique(id: 's1', name: 'Grotte Beni Aad', wilayaId: '14', imagePath: 'assets/images/tlemcen/grotterBeniAad/aad1.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'El Mechouar', wilayaId: '14', imagePath: 'assets/images/tlemcen/elMechouar/mechouar1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'El Writte', wilayaId: '14', imagePath: 'assets/images/tlemcen/elWritte/writ1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Mansourah', wilayaId: '14', imagePath: 'assets/images/tlemcen/mansourah/man1.jpg', rating: 4.7, points: 40),
      ];
    }
    if (wilayaId == '15') { // MOSTAGHANEM
      return [
        SiteTouristique(id: 's1', name: 'Cap Ivi', wilayaId: '15', imagePath: 'assets/images/mosta/capIvi/capivi1.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'Mostaland Park', wilayaId: '15', imagePath: 'assets/images/mosta/mostaland/mosta1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'Sidi Lakhdar', wilayaId: '15', imagePath: 'assets/images/mosta/sidiLakhdar/lakhder1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Phare Cap Ivi', wilayaId: '15', imagePath: 'assets/images/mosta/phareCapIvi/phare1.jpg', rating: 4.7, points: 40),
      ];
    }
    if (wilayaId == '16') { // SIDI BELABAS
      return [
        SiteTouristique(id: 's1', name: 'Place 1er Novembre', wilayaId: '16', imagePath: 'assets/images/sidiBelabbas/placePremierNvmbr/nvmbr1.jpg', rating: 4.8, points: 70),
        SiteTouristique(id: 's2', name: 'Mosquee El Seddik', wilayaId: '16', imagePath: 'assets/images/sidiBelabbas/mosqueeElSeddik/sedik1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's3', name: 'Tessala', wilayaId: '16', imagePath: 'assets/images/sidiBelabbas/tessala/tessala1.jpg', rating: 4.8, points: 50),
        SiteTouristique(id: 's4', name: 'Lake Ben Ali', wilayaId: '16', imagePath: 'assets/images/sidiBelabbas/lakeBenAli/lake1.jpg', rating: 4.7, points: 40),
      ];
    }
    // Default mock data for other wilayas
    return [
      SiteTouristique(id: 's5', name: 'Site 1', wilayaId: wilayaId, imagePath: 'assets/images/placeholder.jpg', rating: 4.5, points: 30),
      SiteTouristique(id: 's6', name: 'Site 2', wilayaId: wilayaId, imagePath: 'assets/images/placeholder.jpg', rating: 4.6, points: 40),
      SiteTouristique(id: 's7', name: 'Site 3', wilayaId: wilayaId, imagePath: 'assets/images/placeholder.jpg', rating: 4.4, points: 25),
      SiteTouristique(id: 's8', name: 'Site 4', wilayaId: wilayaId, imagePath: 'assets/images/placeholder.jpg', rating: 4.7, points: 50),
    ];


  }
}
