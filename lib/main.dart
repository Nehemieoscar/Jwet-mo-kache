import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MatchPendu());
}

class MatchPendu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jwèt Pendu',
      debugShowCheckedModeBanner: false,
      home: EkranJwet(),
    );
  }
}

class EkranJwet extends StatefulWidget {
  @override
  _EkranJwetState createState() => _EkranJwetState();
}

class _EkranJwetState extends State<EkranJwet> {
  // Lis mo yo - se la a mwen itilize Random
  List<String> lisMo = [
    'BONJOU',
    'MESI',
    'KREYOL',
    'MACHIN',
    'TELEFON',
    'MANJE',
    'DLO',
    'KAY',
  ];

  // Endis pou chak mo
  Map<String, String> endisMo = {
    'BONJOU': 'Yon mo pou di bonjou',
    'MESI': 'Yon mo pou di mèsi',
    'KREYOL': 'Lang nou pale',
    'MACHIN': 'Bagay ki woule sou wout',
    'TELEFON': 'Bagay nou itilize pou pale',
    'MANJE': 'Bagay nou manje',
    'DLO': 'Bagay nou bwè',
    'KAY': 'Kote nou rete',
  };

  // Varyab jwèt la
  String moChwazi = '';
  int viRete = 5;
  List<String> letDevin = [];
  bool jwetFini = false;
  String mesaj = '';

  // Sa se Random la pou chwazi mo owaza
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    komanseJwet();
  }

  void komanseJwet() {
    setState(() {
      // Chwazi yon mo owaza - Mwen itilize Random isit la
      // Mwen pran yon nimewo owaza ant 0 ak longè lis la
      int nimewoOwaza = _random.nextInt(lisMo.length);
      moChwazi = lisMo[nimewoOwaza];

      // Reyinisyalize tout bagay
      viRete = 5;
      letDevin = [];
      jwetFini = false;
      mesaj = '';
    });
  }

  void eseyeLet(String let) {
    if (jwetFini || letDevin.contains(let)) {
      return;
    }

    setState(() {
      letDevin.add(let);

      // Si let la pa nan mo a
      if (!moChwazi.contains(let)) {
        viRete = viRete - 1;
      }

      // Tcheke si jwèt la fini
      tchekeJwet();
    });
  }

  void tchekeJwet() {
    // Tcheke si jwè a pedi
    if (viRete <= 0) {
      jwetFini = true;
      mesaj = 'Ou pèdi! Mo a se: $moChwazi';
      return;
    }

    // Tcheke si jwè a genyen
    bool toutLetTrouve = true;
    for (int i = 0; i < moChwazi.length; i++) {
      String let = moChwazi[i];
      if (!letDevin.contains(let)) {
        toutLetTrouve = false;
        break;
      }
    }

    if (toutLetTrouve) {
      jwetFini = true;
      mesaj = 'Ou genyen! Felisitasyon!';
    }
  }

  String montreMo() {
    String rezilta = '';

    for (int i = 0; i < moChwazi.length; i++) {
      String let = moChwazi[i];

      if (letDevin.contains(let)) {
        rezilta += let;
      } else {
        rezilta += '*';  // Men chanjemann nan! Mwen mete asteriks *
      }

      // Mete espas
      rezilta += ' ';
    }

    return rezilta;
  }

  Widget boutonLet(String let) {
    bool dejaItilize = letDevin.contains(let);
    bool letKorek = moChwazi.contains(let);

    Color kouleBouton;
    if (dejaItilize) {
      if (letKorek) {
        kouleBouton = Colors.green;
      } else {
        kouleBouton = Colors.red;
      }
    } else {
      kouleBouton = Colors.blue;
    }

    return Container(
      margin: EdgeInsets.all(3),
      child: ElevatedButton(
        onPressed: jwetFini || dejaItilize ? null : () => eseyeLet(let),
        style: ElevatedButton.styleFrom(
          backgroundColor: kouleBouton,
          foregroundColor: Colors.white,
          minimumSize: Size(35, 45),
        ),
        child: Text(
          let,
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Jwèt Pendu'),
        backgroundColor: Colors.blue,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Row(
              children: [
                Icon(Icons.star, color: Colors.yellow),
                SizedBox(width: 5),
                Text(
                  viRete.toString(),
                  style: TextStyle(fontSize: 20),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              // Mo kache AK ASTERIKS - kòm mande a
              SizedBox(height: 40),
              Text(
                montreMo(),
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 5,
                ),
              ),

              // Afiche konbyen lèt mo a genyen
              SizedBox(height: 10),
              Text(
                'Mo sa a gen ${moChwazi.length} lèt',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              // Endis
              SizedBox(height: 30),
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  endisMo[moChwazi] ?? 'Endis',
                  style: TextStyle(fontSize: 18),
                ),
              ),

              // Mesaj
              SizedBox(height: 30),
              if (mesaj.isNotEmpty)
                Text(
                  mesaj,
                  style: TextStyle(
                    fontSize: 22,
                    color: mesaj.contains('genyen') ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              // Klavye
              SizedBox(height: 40),
              Column(
                children: [
                  // Premye liy
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: 'QWERTYUIOP'.split('').map((let) {
                      return boutonLet(let);
                    }).toList(),
                  ),

                  // Dezyèm liy
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: 'ASDFGHJKL'.split('').map((let) {
                      return boutonLet(let);
                    }).toList(),
                  ),

                  // Twazyèm liy
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: 'ZXCVBNM'.split('').map((let) {
                      return boutonLet(let);
                    }).toList(),
                  ),
                ],
              ),

              // Bouton Rejwe
              SizedBox(height: 40),
              ElevatedButton(
                onPressed: komanseJwet,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
                child: Text(
                  'Rejwe',
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}