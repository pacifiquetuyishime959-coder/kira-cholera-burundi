class HealthFacility {
  final String nameFr;
  final String nameRn;
  final String typeFr;
  final String typeRn;
  final String province;
  final String addressFr;
  final String addressRn;
  final String phone;
  final bool isVerified;

  const HealthFacility({
    required this.nameFr,
    required this.nameRn,
    required this.typeFr,
    required this.typeRn,
    required this.province,
    required this.addressFr,
    required this.addressRn,
    required this.phone,
    this.isVerified = true,
  });
}

class HealthAlert {
  final String titleFr;
  final String titleRn;
  final String zone;
  final String date;
  final String sourceFr;
  final String sourceRn;
  final String messageFr;
  final String messageRn;

  const HealthAlert({
    required this.titleFr,
    required this.titleRn,
    required this.zone,
    required this.date,
    required this.sourceFr,
    required this.sourceRn,
    required this.messageFr,
    required this.messageRn,
  });
}

class QuizQuestion {
  final String questionFr;
  final String questionRn;
  final List<String> optionsFr;
  final List<String> optionsRn;
  final int correctIndex;
  final String explanationFr;
  final String explanationRn;

  const QuizQuestion({
    required this.questionFr,
    required this.questionRn,
    required this.optionsFr,
    required this.optionsRn,
    required this.correctIndex,
    required this.explanationFr,
    required this.explanationRn,
  });
}

const List<HealthFacility> burundiCareCenters = [
  HealthFacility(
    nameFr: 'Centre de Traitement du Choléra (CTC) — Prince Régent Charles',
    nameRn: 'Ikigo kivura Kolera (CTC) — Prince Régent Charles',
    typeFr: 'Centre de traitement du choléra',
    typeRn: 'Ikigo kivura Kolera',
    province: 'Bujumbura Mairie',
    addressFr: 'Zone Rohero, Commune Mukaza (À confirmer avec partenaire santé)',
    addressRn: 'Zone Rohero, Komine Mukaza (Vyemezwa n’ababijejwe)',
    phone: '+257 22 22 22 00',
  ),
  HealthFacility(
    nameFr: 'Point de Réhydratation Orale (PRO) — Kamenge / Buyenzi',
    nameRn: 'Ahantu batanga amazi y’ubuzima (PRO) — Kamenge / Buyenzi',
    typeFr: 'Point de réhydratation orale',
    typeRn: 'Ahantu batanga SRO',
    province: 'Bujumbura Mairie',
    addressFr: 'Commune Ntahangwa / Mukaza · Accès prioritaire',
    addressRn: 'Komine Ntahangwa / Mukaza · Kwakira abaje bihuta',
    phone: '112 / Numéro vert santé',
  ),
  HealthFacility(
    nameFr: 'Hôpital Régional de Rumonge — Unité d’isolement',
    nameRn: 'Ibitaro vy’intara ya Rumonge — Igice c’indwara zandukira',
    typeFr: 'Hôpital / Unité Choléra',
    typeRn: 'Ibitaro bikuru',
    province: 'Rumonge',
    addressFr: 'Centre-ville Rumonge · Littoral du lac Tanganyika',
    addressRn: 'Hagati mu gisagara ca Rumonge · Inkengera y’ikiyaga Tanganyika',
    phone: '+257 22 50 11 00',
  ),
  HealthFacility(
    nameFr: 'Hôpital de District de Cibitoke (Rugombo)',
    nameRn: 'Ibitaro vy’intara ya Cibitoke (Rugombo)',
    typeFr: 'Centre de soins / Urgences',
    typeRn: 'Ikigo c’amagara y’abantu',
    province: 'Cibitoke',
    addressFr: 'Chef-lieu Rugombo · Plaine de la Rusizi',
    addressRn: 'Muri komine Rugombo · Mu kiyaya ca Rusizi',
    phone: '+257 22 51 20 00',
  ),
  HealthFacility(
    nameFr: 'Hôpital Régional de Gitega — Service des Urgences',
    nameRn: 'Ibitaro bikuru vy’intara ya Gitega',
    typeFr: 'Hôpital Régional',
    typeRn: 'Ibitaro bikuru',
    province: 'Gitega',
    addressFr: 'Quartier Musinzira, Gitega',
    addressRn: 'Karitiye Musinzira, Gitega',
    phone: '+257 22 40 21 00',
  ),
  HealthFacility(
    nameFr: 'Hôpital Régional de Ngozi — Urgences & Réhydratation',
    nameRn: 'Ibitaro bikuru vy’intara ya Ngozi',
    typeFr: 'Hôpital Régional',
    typeRn: 'Ibitaro bikuru',
    province: 'Ngozi',
    addressFr: 'Centre-ville Ngozi',
    addressRn: 'Hagati mu gisagara ca Ngozi',
    phone: '+257 22 30 22 00',
  ),
];

const List<HealthAlert> officialAlerts = [
  HealthAlert(
    titleFr: 'ALERTE SANITAIRE · Renforcement de la prévention',
    titleRn: 'ITANGAZO RY’AMAGARA Y’ABANTU · Kwikingira Kolera',
    zone: 'Bujumbura Mairie · Rumonge · Cibitoke',
    date: 'Bulletin officiel · Mode hors-ligne',
    sourceFr: 'Autorités sanitaires & partenaires autorisés',
    sourceRn: 'Ubushikiranganji bw’amagara y’abantu n’abafatanyabikorwa',
    messageFr:
        'Les habitants des zones riveraines sont invités à consommer exclusivement de l’eau potable traitée ou bouillie, à se laver fréquemment les mains avec de l’eau et du savon et à consulter immédiatement en cas de diarrhée aqueuse abondante.',
    messageRn:
        'Ababa mu turere twegereye amazi barasabwa kunywa amazi meza atetse canke atunganijwe neza, gukaraba intoki n’amazi meza n’isabuni kenshi, no kwihutira kwa muganga igihe cose habonetse ugucibwamwo gukabije.',
  ),
  HealthAlert(
    titleFr: 'CONSIGNE DE PRÉVENTION · Hygiène de l’eau et des aliments',
    titleRn: 'IMPANURO ZO KWIKINGIRA · Isuku ry’amazi n’ibifungurwa',
    zone: 'Ensemble du territoire du Burundi',
    date: 'Recommandation OMS / Santé publique',
    sourceFr: 'Coordination nationale de prévention',
    sourceRn: 'Urwego rujejwe gukinga indwara z’ibiza',
    messageFr:
        'Couvrez toujours les récipients d’eau potable, lavez les fruits et légumes à l’eau propre, mangez les repas bien chauds et utilisez uniquement des latrines propres.',
    messageRn:
        'Pfundikira neza ibikoresho bibikamwo amazi yo kunywa, oza neza ivyamwa n’imboga n’amazi meza, fungura ibifungurwa bishushe kandi ukoreshe imisarani yubatse neza.',
  ),
];

const List<QuizQuestion> choleraQuizQuestions = [
  QuizQuestion(
    questionFr:
        'Une personne commence à avoir une diarrhée aqueuse abondante pendant une alerte choléra. Quelle est la meilleure réaction ?',
    questionRn:
        'Umuntu atanguye gucibwamwo amazi menshi mu gihe ca kolera. Ikintu ca mbere co gukora ni igiki ?',
    optionsFr: [
      'Attendre deux jours pour voir si cela passe tout seul.',
      'Lui donner une solution de réhydratation orale (SRO) si elle peut boire et l’emmener rapidement vers un centre de santé.',
      'Lui donner uniquement des antibiotiques achetés sans ordonnance.',
    ],
    optionsRn: [
      'Kurindira imisi ibiri kugira urabe ko bihera vyonyene.',
      'Kumuha amazi y’ubuzima (SRO) niba ashobora kunywa no kumujana vyihuta ku kigo c’amagara y’abantu.',
      'Kumuha imiti yaguzwe hatabayeho impanuro ya muganga.',
    ],
    correctIndex: 1,
    explanationFr:
        'Il faut commencer immédiatement la réhydratation orale et conduire le malade sans délai vers une structure de santé. Ne jamais retarder la consultation.',
    explanationRn:
        'Bategerezwa gutangura kumwuhira amazi y’ubuzima (SRO) ubwo nyene no kumujana kwa muganga vuba na vuba. Ntimukigere muteba.',
  ),
  QuizQuestion(
    questionFr:
        'Quelles sont les proportions exactes de l’OMS pour préparer 1 litre de solution de réhydratation maison en l’absence de sachet SRO ?',
    questionRn:
        'Ni ibipimo ibihe vyemejwe n’ishirahamwe OMS vyo gutegura ilitiro 1 y’amazi y’ubuzima mu gihe udafise agasashi ka SRO ?',
    optionsFr: [
      '1 litre d’eau potable + 6 cuillères à café rases de sucre + 1/2 cuillère à café rase de sel.',
      '1 litre d’eau de rivière + 3 cuillères à soupe de sel + 1 cuillère de sucre.',
      '1 litre d’eau potable + 2 cuillères à soupe de sel uniquement.',
    ],
    optionsRn: [
      'Ilitiro 1 y’amazi meza + utuyiko 6 dutoya tw’isukari + igice c’akayiko gatoya k’umunyu.',
      'Ilitiro 1 y’amazi y’uruzi + ibiyiko 3 binini vy’umunyu + akayiko k’isukari.',
      'Ilitiro 1 y’amazi meza + ibiyiko 2 binini vy’umunyu gusa.',
    ],
    correctIndex: 0,
    explanationFr:
        'Respectez strictement : 1 litre d’eau potable, 6 cuillères à café rases de sucre et 1/2 cuillère à café rase de sel. Trop de sel est dangereux.',
    explanationRn:
        'Kurikiza neza ibipimo : ilitiro 1 y’amazi meza, utuyiko 6 dutoya tw’isukari n’igice c’akayiko gatoya k’umunyu. Umunyu mwinshi urabangamira ubuzima.',
  ),
  QuizQuestion(
    questionFr:
        'Quel geste simple protège efficacement toute la famille contre la transmission du choléra ?',
    questionRn:
        'Ni igikorwa ikihe gikingira umuryango wose kwandura indwara ya kolera ?',
    optionsFr: [
      'Se laver les mains avec de l’eau propre et du savon avant de manger, après les toilettes et après avoir aidé un malade.',
      'Se rincer les mains rapidement avec de l’eau sans savon.',
      'Partager la même tasse pour boire de l’eau non bouillie.',
    ],
    optionsRn: [
      'Gukaraba intoki n’amazi meza n’isabuni imbere yo gufungura, uvuye mu musarani n’inyuma yo gufasha umurwayi.',
      'Kunyuguza intoki n’amazi gusa ata sabuni.',
      'Gusangira igikombe kimwe c’amazi adatetse.',
    ],
    correctIndex: 0,
    explanationFr:
        'Le lavage des mains à l’eau et au savon, associé à la consommation d’eau potable et à l’usage de latrines propres, bloque la transmission.',
    explanationRn:
        'Gukaraba intoki n’amazi meza n’isabuni, kunywa amazi meza no gukoresha imisarani isukuye birakingira ikwirakwizwa rya kolera.',
  ),
];
