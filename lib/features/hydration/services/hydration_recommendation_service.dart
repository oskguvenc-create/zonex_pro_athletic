class HydrationRecommendationService {
  static const Map<String, String> _trTexts = {
    'perfect_hydration':
        'Hidrasyon seviyeniz ideal. Bu seviyeyi korumak için gün boyunca düzenli sıvı alımına devam edin.',

    'good_hydration':
        'Hidrasyon durumunuz iyi. Performansınızı korumak için sıvı alımınızı ihmal etmeyin.',

    'increase_fluids':
        'Hidrasyon seviyeniz düşmeye başlamış. Gün içinde sıvı alımınızı artırmanız önerilir.',

    'drink_more_water':
        'Düşük hidrasyon seviyesi tespit edildi. Performans ve sağlık için daha fazla su tüketmelisiniz.',

    'urgent_hydration_needed':
        'Ciddi derecede sıvı eksikliği mevcut. Derhal yeterli miktarda sıvı almanız önerilir.',
  };

  static String getText(String recommendationKey, {String locale = 'tr'}) {
    switch (locale) {
      case 'tr':
      default:
        return _trTexts[recommendationKey] ??
            'Hidrasyon durumu için öneri bulunamadı.';
    }
  }
}
