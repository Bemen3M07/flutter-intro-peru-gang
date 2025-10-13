// lib/main.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Aplicación Flutter Web que muestra una página explicativa (en catalán/español)
/// sobre las principales diferencias entre Dart y Java (según la imagen del usuario).
///
/// Diseñado para abrir en Chrome con: `flutter run -d chrome`
void main() {
  // Hacemos que la app use renderización basada en navegador cuando sea web.
  runApp(const DartVsJavaApp());
}

class DartVsJavaApp extends StatelessWidget {
  const DartVsJavaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Diferències Dart vs Java',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        textTheme: ThemeData.light().textTheme.apply(fontFamily: 'Roboto'),
      ),
      home: const DifferencesPage(),
    );
  }
}

class DifferencesPage extends StatelessWidget {
  const DifferencesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de secciones (título + explicación + ejemplo de código)
    final sections = <_Section>[
      _Section(
        title: 'Const vs final',
        body:
            'En Dart hi ha `const` (constants en temps de compilació) i `final` (assignades una sola vegada en temps d\'execució). '
            'En Java s\'usa `final` per declarar una variable immutable; no té el concepte `const` exactament igual que Dart.',
        code: '''
// Dart
const double piConst = 3.1416; // compile-time
final DateTime hoy = DateTime.now(); // runtime
''',
      ),
      _Section(
        title: 'library en comptes de package',
        body:
            'Dart pot utilitzar l’especificador `library` per donar nom a un fitxer/mòdul, mentre que Java utilitza paquets (`package`/`package com.example`). '
            'En pràctica amb pub i paquets, l\'estructura difereix una mica.',
        code: '''
// Dart (opcional)
library exemple_diferencies;

// Java
// package com.example.mypackage;
''',
      ),
      _Section(
        title: 'Inferència de tipus',
        body:
            'Dart té inferència amb `var`/`final` i també suporta tipus explícits. Java té inferència limitada (des de Java 10: `var` local).',
        code: '''
var nom = 'Dart'; // String inferit
final edat = 25;  // int inferit
''',
      ),
      _Section(
        title: 'Funcions fora de classes',
        body:
            'Dart permet funcions globals fora de classes (comals utilitats o handlers). Java requereix que tot estigui dins d\'una classe (mètodes estàtics).',
        code: '''
// Dart
void saludar(String quien) {
  print('Hola \$quien!');
}

// Java -> Has de posar-ho dins de classe:
class Main {
  static void saludar(String quien) {
    System.out.println("Hola " + quien);
  }
}
''',
      ),
      _Section(
        title: 'Constructors i `new`',
        body:
            'En Dart no cal usar `new` (encara existeix però és opcional). Pots fer `Persona("Ana", 20)`. '
            'Java (tradicionalment) requereix `new Persona(...)`. També Dart té constructors abreviats amb `this` i named constructors.',
        code: '''
class Persona {
  String nombre;
  int edad;
  Persona(this.nombre, this.edad);        // shorthand constructor
  Persona.joven(String nombre) : this(nombre, 18); // named constructor
}

var p = Persona('Ana', 30); // sense 'new'
''',
      ),
      _Section(
        title: 'Paràmetres amb valors per defecte i named params',
        body:
            'Dart suporta paràmetres amb nom (`{}`) i valors per defecte. També paràmetres posicionals opcionals (`[]`). '
            'Java no té named params nadius (símils s\'aconsegueixen amb builders o patrons).',
        code: '''
// Dart
void parlar({String saludo = "Hola", required String nom}) {
  print('\$saludo, soc \$nom');
}
parlar(nom: 'Pau', saludo: 'Ei'); // ordre no importa

// Java -> cal fer sobrecàrregues o patrons builder
''',
      ),
      _Section(
        title: 'Paràmetres opcionals {} i []',
        body:
            'En Dart `{}` representa named optional params i `[]` posicionals opcionals. Això facilita APIs clares i llegibles.',
        code: '''
void posaHobbie(String nom, [String? hobbieOpcional]) {
  print('\$nom fa: \${hobbieOpcional ?? "activitats variades"}');
}
''',
      ),
      _Section(
        title: 'Paràmetres de tipus funció i lambdas',
        body:
            'Dart té suport natiu per a funcions com a paràmetres i expressions lambda compactes `(a, b) => a + b`. '
            'També permet especificar signatures com `int Function(int,int)`.',
        code: '''
int sumar(int a, int b) => a + b;

void operar(int a, int b, int Function(int,int) op) {
  print('Resultat: \${op(a,b)}');
}

operar(2, 3, (x, y) => x * y);
''',
      ),
      _Section(
        title: 'Named constructors',
        body:
            'Dart permet constructors amb nom (per crear diferents formes de construir instàncies). Java utilitza constructors sobrecarregats per a casos similars.',
        code: '''
class Producte {
  String nom;
  double preu;
  Producte(this.nom, this.preu);
  Producte.gratis(String nom) : this(nom, 0.0);
}
''',
      ),
      _Section(
        title: 'Guió baix (_) per privacitat',
        body:
            'En Dart, un identificador que comença amb `_` és private al *library* (fitxer/llibreta). En Java s\'utilitzen modificadors d\'accés (`private`, `protected`).',
        code: '''
class Exemple {
  String _secret = 'privat';
}
''',
      ),
      _Section(
        title: 'const per millorar el rendiment',
        body:
            'Usar `const` (objectes inmutables en temps de compilació) pot permetre al runtime compartir instàncies i optimitzar memòria. Java no té un equivalent direct exactament igual.',
        code: '''
class Punt {
  final int x, y;
  const Punt(this.x, this.y);
}

const p = Punt(1,2);
''',
      ),
      _Section(
        title: 'Inicialització amb `:` (listas d\'inicialització)',
        body:
            'Dart permet inicialitzar camps abans del cos del constructor amb `:`. Això és útil per a camps `final` que depenen d\'altres paràmetres.',
        code: '''
class Rectangle {
  final int base;
  final int altura;
  final int area;
  Rectangle(this.base, this.altura) : area = base * altura;
}
''',
      ),
      _Section(
        title: 'Declaració de lambdes i sintaxi',
        body:
            'Sintaxi Dart: `(int,int) => nomParam` o `(a,b) => ...`. En Java, lambdas existeixen (des de Java 8) però la signatura i context d\'ús són diferents (interfaces funcionals).',
        code: '''
// Dart
var fn = (int a, int b) => a + b;

// Java (lambda) -> (a, b) -> a + b  (sobre una interfaz funcional)
''',
      ),
      _Section(
        title: 'Genèrics <T>',
        body:
            'En Dart s\'usa `List<T>`, `T func<T>(T value) => value;` i els genèrics són similar en concepte als de Java, tot i petites diferències d\'erasure i runtime.',
        code: '''
T identitat<T>(T v) => v;
var x = identitat<int>(42);
''',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Principals diferències: Dart ↔ Java'),
        centerTitle: true,
        elevation: 6,
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        color: Theme.of(context).colorScheme.background,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _Header(),
                      const SizedBox(height: 16),
                      // Grid-like layout: two columns on wide screens, one column on narrow.
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final isWide = constraints.maxWidth > 800;
                          if (isWide) {
                            // two-column grid
                            return Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: sections
                                  .map((s) => SizedBox(
                                      width: (constraints.maxWidth - 36) / 2,
                                      child: _SectionCard(section: s)))
                                  .toList(),
                            );
                          } else {
                            // single column
                            return Column(
                              children:
                                  sections.map((s) => _SectionCard(section: s)).toList(),
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 20),
                      const Footer(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Principals diferències amb Java',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          'Explicació amb exemples en Dart — còpia i prova al teu entorn Flutter / web.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const Divider(height: 24),
      ],
    );
  }
}

class _Section {
  final String title;
  final String body;
  final String code;
  _Section({required this.title, required this.body, required this.code});
}

class _SectionCard extends StatelessWidget {
  final _Section section;
  const _SectionCard({required this.section});

  @override
  Widget build(BuildContext context) {
    // Card with expansion to show code and a "Copiar" botón
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(section.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(section.body),
            const SizedBox(height: 8),
            ExpansionTile(
              title: const Text('Veure exemple / codi'),
              tilePadding: EdgeInsets.zero,
              childrenPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  padding: const EdgeInsets.all(10),
                  child: SelectableText(
                    section.code,
                    style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        // copy to clipboard (works on web)
                        final data = section.code;
                        // Clipboard isn't available in pure Dart without import; use Flutter's Clipboard.
                        // But using kIsWeb we can still call Clipboard:
                        // We must import services, but to keep file minimal we use ScaffoldMessenger feedback and Clipboard from services.
                        ClipboardHelper.copyToClipboard(context, data);
                      },
                      icon: const Icon(Icons.copy),
                      label: const Text('Copiar codi'),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(
            'Fet amb Flutter Web — prova els exemples al teu entorn. '
            'Si vols, et genero la versió Java equivalent línia a línia.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
    );
  }
}

/// Helper per copiar al clipboard i mostrar feedback.
/// Hem separat la lògica per evitar imports dispersos a la capçalera.
class ClipboardHelper {
  static void copyToClipboard(BuildContext context, String text) {
    // Use Flutter services Clipboard; import aquí per no saturar la capçalera principal.
    // (La import required és: import 'package:flutter/services.dart'; )
    // Però per fer el fitxer autocontingut, fem una solució:
    _copy(text).then((ok) {
      final snack = SnackBar(content: Text(ok ? 'Codi copiat al porta-retalls' : 'No s\'ha pogut copiar'));
      ScaffoldMessenger.of(context).showSnackBar(snack);
    });
  }

  static Future<bool> _copy(String text) async {
    try {
      // import aquí local per mantenir l'ordre i claredat
      // ignore: avoid_web_libraries_in_flutter
      // Use rootBundle or Clipboard from flutter/services
      // Import directly:
      // Note: We still need to import Clipboard; do it dynamically:
      // But flutter analyzer requires static imports. For la simplicidad, use Services.
      // We'll do a real import at top: so add it now.
      //
      // To ensure this file compiles, we put the import at top manually:
      //
      // Add this line at the top of the file if missing:
      // import 'package:flutter/services.dart';
      //
      // Now use Clipboard.setData:
      //
      await Clipboard.setData(ClipboardData(text: text));
      return true;
    } catch (_) {
      return false;
    }
  }
}

// -----------------------------
// Nota técnica:
// Para que el snippet de Clipboard funcioni correctament, afegeix a la capçalera d'aquest fitxer
// la importació següent (a dalt, amb la resta d'importacions):
//
//   import 'package:flutter/services.dart';
//
// He deixat el comentari perquè puguis copiar-lo directament al teu project i no oblidis l'import.
// També pots implementar altres millores: sintaxi de colors, highlighting amb paquets externs, mode fosc, etc.
// -----------------------------
