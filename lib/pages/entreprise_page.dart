import 'package:flutter/material.dart';

class EntreprisePage extends StatefulWidget {
  const EntreprisePage({super.key});

  @override
  State<EntreprisePage> createState() => _EntreprisePageState();
}

class _EntreprisePageState extends State<EntreprisePage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _rccmController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nifController = TextEditingController();

  String? _region;
  String? _prefecture;
  String? _commune;
  String? _quartier;

  final List<String> regions = [
    'Conakry',
    'Kindia',
    'Boké',
    'Mamou',
    'Labé',
    'Faranah',
    'Kankan',
    'Nzérékoré',
  ];

  final Map<String, Map<String, Map<String, List<String>>>> guineeMap = {
    'Conakry': {
      'Conakry': {
        'Kaloum': ['Almamya','Boulbinet','Coronthie','Sandervalia','Tombo'],
        'Dixinn': ['Bellevue','Hafia','Minière','Taouyah','Landréah','Camayenne'],
        'Matam': ['Bonfi','Madina','Matam Centre','Coléah','Matam Lido'],
        'Ratoma': ['Hamdallaye','Cosa','Wanindara','Koloma','Kaporo','Taouyah','Simanbossia','Nongo','Conteya'],
        'Matoto': ['Matoto Centre','Entag','Yimbaya','Kissosso','Simbaya','Dabompa','Gbessia Port','Sangarédi'],
        'Lambanyi': ['Kipé','Nongo Taady','Nongo','Lambanyi Centre','Fassia'],
        'Sonfonia': ['Sonfonia Centre','Kountia','Yattaya','T8','Carrière'],
        'Tombolia': ['Tombolia Centre','Dabondy','Kobaya','Dabompa Plateau'],
        'Gbessia': ['Gbessia Centre','Gbessia Cité','Gbessia Kondébounyi'],
        'Kagbelen': ['Kagbelen Centre','Kagbelen Plateau','Kagbelen Village'],
        'Sanoyah': ['Sanoyah Centre','Sanoyah Plateau','Sanoyah Rails'],
      }
    },
    'Kindia': {
      'Coyah': {
        'Coyah Centre': ['Coyah Ville','Manéah','Sérédou'],
        'Manéah': ['Manéah Village','Manéah Plateau'],
        'Sérédou': ['Sérédou Centre','Sérédou Marché'],
      },
      'Dubréka': {
        'Tanéné': ['Tanéné Centre','Tanéné Port'],
        'Lansanya': ['Lansanya Village','Lansanya Marché'],
        'Nzalakoro': ['Nzalakoro Centre','Nzalakoro Plateau'],
      },
      'Forécariah': {
        'Kaback': ['Kaback Centre','Kaback Village'],
        'Kandia': ['Kandia Centre','Kandia Marché'],
        'Wonkifong': ['Wonkifong Village','Wonkifong Centre'],
      },
      'Kindia': {
        'Damakania': ['Damakania Centre','Damakania Plateau'],
        'Kolenté': ['Kolenté Centre','Kolenté Village'],
        'Mambia': ['Mambia Centre','Mambia Village'],
      },
      'Télimélé': {
        'Koba': ['Koba Centre','Koba Village'],
        'Daramagnaki': ['Daramagnaki Centre','Daramagnaki Plateau'],
      },
    },
    'Boké': {
      'Boffa': {'Boffa Centre': ['Boffa Ville','Tamita']},
      'Boké': {'Boké Centre': ['Boké Ville','Kolaboui']},
      'Fria': {'Fria Centre': ['Fria Ville','Tormelin']},
      'Gaoual': {'Gaoual Centre': ['Gaoual Ville','Kounsitel']},
      'Koundara': {'Koundara Centre': ['Koundara Ville','Sareboido']},
    },
    'Mamou': {
      'Dalaba': {'Dalaba Centre': ['Dalaba Ville','Ditinn']},
      'Mamou': {'Mamou Centre': ['Mamou Ville','Soyah']},
      'Pita': {'Pita Centre': ['Pita Ville','Timbi Madina']},
    },
    'Labé': {
      'Koubia': {'Koubia Centre': ['Koubia Ville']},
      'Labé': {'Labé Centre': ['Labé Ville','Tata 1','Tata 2']},
      'Lélouma': {'Lélouma Centre': ['Lélouma Ville']},
      'Mali': {'Mali Centre': ['Mali Ville']},
      'Tougué': {'Tougué Centre': ['Tougué Ville']},
    },
    'Faranah': {
      'Dabola': {'Dabola Centre': ['Dabola Ville']},
      'Dinguiraye': {'Dinguiraye Centre': ['Dinguiraye Ville']},
      'Faranah': {'Faranah Centre': ['Faranah Ville']},
      'Kissidougou': {'Kissidougou Centre': ['Kissidougou Ville']},
    },
    'Kankan': {
      'Kankan': {'Kankan Centre': ['Kankan Ville']},
      'Kérouané': {'Kérouané Centre': ['Kérouané Ville']},
      'Kouroussa': {'Kouroussa Centre': ['Kouroussa Ville']},
      'Mandiana': {'Mandiana Centre': ['Mandiana Ville']},
      'Siguiri': {'Siguiri Centre': ['Siguiri Ville']},
    },
    'Nzérékoré': {
      'Beyla': {'Beyla Centre': ['Beyla Ville']},
      'Guéckédou': {'Guéckédou Centre': ['Guéckédou Ville']},
      'Lola': {'Lola Centre': ['Lola Ville']},
      'Macenta': {'Macenta Centre': ['Macenta Ville']},
      'Nzérékoré': {'Nzérékoré Centre': ['Nzérékoré Ville']},
      'Yomou': {'Yomou Centre': ['Yomou Ville']},
    },
  };

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF546E5F), // fond vert
      appBar: AppBar(
        title: const Text("Formulaire Entreprise"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white, // container blanc
              borderRadius: BorderRadius.circular(12),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "FORMULAIRE ENTREPRISE",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 20),

                  /// NOM
                  TextFormField(
                    controller: _nomController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.business),
                      labelText: "Nom entreprise",
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        v == null || v.isEmpty ? "Champ obligatoire" : null,
                  ),
                  const SizedBox(height: 15),

                  /// CONTACT
                  TextFormField(
                    controller: _contactController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.phone),
                      labelText: "Téléphone",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 15),

                  /// RCCM
                  TextFormField(
                    controller: _rccmController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.description),
                      labelText: "RCCM",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 15),

                  /// NIF
                  TextFormField(
                    controller: _nifController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.confirmation_number),
                      labelText: "NIF",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 15),

                  /// REGION
                  DropdownButtonFormField<String>(
                    value: _region,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.map),
                      labelText: "Région",
                      border: OutlineInputBorder(),
                    ),
                    items: guineeMap.keys
                        .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _region = value;
                        _prefecture = null;
                        _commune = null;
                        _quartier = null;
                      });
                    },
                  ),
                  const SizedBox(height: 15),

                  /// PREFECTURE
                  DropdownButtonFormField<String>(
                    value: _prefecture,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.location_city),
                      labelText: "Préfecture",
                      border: OutlineInputBorder(),
                    ),
                    items: _region == null
                        ? []
                        : guineeMap[_region]!.keys
                            .map((p) =>
                                DropdownMenuItem(value: p, child: Text(p)))
                            .toList(),
                    onChanged: (value) {
                      setState(() {
                        _prefecture = value;
                        _commune = null;
                        _quartier = null;
                      });
                    },
                  ),
                  const SizedBox(height: 15),

                  /// COMMUNE
                  DropdownButtonFormField<String>(
                    value: _commune,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.home_work),
                      labelText: "Commune",
                      border: OutlineInputBorder(),
                    ),
                    items: (_region == null || _prefecture == null)
                        ? []
                        : guineeMap[_region]![_prefecture]!.keys
                            .map((c) =>
                                DropdownMenuItem(value: c, child: Text(c)))
                            .toList(),
                    onChanged: (value) {
                      setState(() {
                        _commune = value;
                        _quartier = null;
                      });
                    },
                  ),
                  const SizedBox(height: 15),

                  /// QUARTIER
                  DropdownButtonFormField<String>(
                    value: _quartier,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.place),
                      labelText: "Quartier",
                      border: OutlineInputBorder(),
                    ),
                    items: (_region == null ||
                            _prefecture == null ||
                            _commune == null)
                        ? []
                        : guineeMap[_region]![_prefecture]![_commune]!
                            .map((q) =>
                                DropdownMenuItem(value: q, child: Text(q)))
                            .toList(),
                    onChanged: (value) {
                      setState(() {
                        _quartier = value;
                      });
                    },
                  ),
                  const SizedBox(height: 20),

                  /// MOT DE PASSE
                  TextFormField(
                    controller: _passwordController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.lock),
                      labelText: "Mot de passe",
                      border: OutlineInputBorder(),
                    ),
                    obscureText: true,
                    validator: (v) =>
                        v == null || v.isEmpty ? "Champ obligatoire" : null,
                  ),
                  const SizedBox(height: 25),

                  /// BOUTON
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 18, 75, 20),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Entreprise enregistrée !"),
                            ),
                          );
                        }
                      },
                      child: const Text("Enregistrer",style: TextStyle(
                            color: Color.fromARGB(255, 242, 244, 242),
                            fontSize: 16),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}