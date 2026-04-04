import '../models/wilaya.dart';

class WilayaRepository {
  static Future<List<Wilaya>> fetchWilayasByRegion(String regionId) async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 500));

    final mockData = {
      '1': [
        // North
        Wilaya(
          id: 'w1',
          name: 'Algiers',
          regionId: '1',
          imagePath: 'assets/images/algiers.jpg',
          arabicName: 'الجزائر',
        ),
        Wilaya(
          id: 'w2',
          name: 'Blida',
          regionId: '1',
          imagePath: 'assets/images/blida.jpg',
          arabicName: 'البليدة',
        ),
        Wilaya(
          id: 'w3',
          name: 'Boumerdès',
          regionId: '1',
          imagePath: 'assets/images/boumerdes.jpg',
          arabicName: 'بومرداس',
        ),
        Wilaya(
          id: 'w4',
          name: 'Tipasa',
          regionId: '1',
          imagePath: 'assets/images/tipasa.jpg',
          arabicName: 'تيبازة',
        ),
      ],
      '2': [
        // South
        Wilaya(
          id: 'w5',
          name: 'Tamanrasset',
          regionId: '2',
          imagePath: 'assets/images/tamanrasset.jpg',
          arabicName: 'تمنراست',
        ),
        Wilaya(
          id: 'w6',
          name: 'Adrar',
          regionId: '2',
          imagePath: 'assets/images/adrar.jpg',
          arabicName: 'أدرار',
        ),
        Wilaya(
          id: 'w7',
          name: 'Illizi',
          regionId: '2',
          imagePath: 'assets/images/illizi.jpg',
          arabicName: 'إليزي',
        ),
        Wilaya(
          id: 'w8',
          name: 'Ouargla',
          regionId: '2',
          imagePath: 'assets/images/ouargla.jpg',
          arabicName: 'ورقلة',
        ),
      ],
      '3': [
        // East
        Wilaya(
          id: 'w9',
          name: 'Annaba',
          regionId: '3',
          imagePath: 'assets/images/annaba.jpg',
          arabicName: 'عنابة',
        ),
        Wilaya(
          id: 'w10',
          name: 'Skikda',
          regionId: '3',
          imagePath: 'assets/images/skikda.jpg',
          arabicName: 'سقيدة',
        ),
        Wilaya(
          id: 'w11',
          name: 'Constantine',
          regionId: '3',
          imagePath: 'assets/images/constantine.jpg',
          arabicName: 'قسنطينة',
        ),
        Wilaya(
          id: 'w12',
          name: 'Guelma',
          regionId: '3',
          imagePath: 'assets/images/guelma.jpg',
          arabicName: 'قالمة',
        ),
      ],
      '4': [
        // West
        Wilaya(
          id: 'w13',
          name: 'Saida',
          regionId: '4',
          imagePath: 'assets/images/saida.jpg',
          arabicName: 'سعيدة',
        ),
        Wilaya(
          id: 'w14',
          name: 'Tlemcen',
          regionId: '4',
          imagePath: 'assets/images/tlemcen.jpg',
          arabicName: 'تلمسان',
        ),
        Wilaya(
          id: 'w15',
          name: 'Mascara',
          regionId: '4',
          imagePath: 'assets/images/mascara.jpg',
          arabicName: 'معسكر',
        ),
        Wilaya(
          id: 'w16',
          name: 'Tiaret',
          regionId: '4',
          imagePath: 'assets/images/tiaret.jpg',
          arabicName: 'تيارت',
        ),
      ],
    };

    return mockData[regionId] ?? [];
  }
}
