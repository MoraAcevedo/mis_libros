import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

void main() => runApp(const MyApp());

const Color kBurgundy = Color(0xFF16233F);
const Color kBurgundyDark = Color(0xFF0E1830);
const Color kGold = Color(0xFF335C85);
const Color kIvory = Color(0xFFF7F4EF);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Biblioteca Personal',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Times New Roman',
        scaffoldBackgroundColor: kIvory,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kBurgundy,
          primary: kBurgundy,
          secondary: kGold,
          surface: kIvory,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: kBurgundy,
          foregroundColor: kIvory,
          centerTitle: true,
          elevation: 2,
          titleTextStyle: TextStyle(
            fontFamily: 'Times New Roman',
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            color: kIvory,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kBurgundy,
            foregroundColor: kIvory,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            textStyle: const TextStyle(
              fontFamily: 'Times New Roman',
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: kGold,
          foregroundColor: kIvory,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: kBurgundy, width: 2),
          ),
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

class Book {
  final String title;
  final String author;
  final double rating;
  final String synopsis;
  final String opinion;
  final String quotes;
  final String imageBase64;
  final DateTime dateAdded;

  Book({
    required this.title,
    required this.author,
    required this.rating,
    this.synopsis = '',
    this.opinion = '',
    this.quotes = '',
    this.imageBase64 = '',
    DateTime? dateAdded,
  }) : dateAdded = dateAdded ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'title': title,
    'author': author,
    'rating': rating,
    'synopsis': synopsis,
    'opinion': opinion,
    'quotes': quotes,
    'imageBase64': imageBase64,
    'dateAdded': dateAdded.toIso8601String(),
  };

  factory Book.fromJson(Map<String, dynamic> json) => Book(
    title: json['title'] as String,
    author: json['author'] as String,
    rating: (json['rating'] as num).toDouble(),
    synopsis: json['synopsis'] as String? ?? '',
    opinion: json['opinion'] as String? ?? '',
    quotes: json['quotes'] as String? ?? '',
    imageBase64: json['imageBase64'] as String? ?? '',
    dateAdded: DateTime.parse(json['dateAdded'] as String),
  );
}

List<Book> librosBase() => [
  Book(
    title: '1984',
    author: 'George Orwell',
    rating: 9.8,
    synopsis:
    'Un país totalitario gobernado por el Gran Hermano vigila cada pensamiento de sus ciudadanos. Winston Smith, encargado de reescribir la historia para el Partido, empieza a cuestionar el régimen y a enamorarse en secreto.',
    opinion:
    'Inquietantemente actual; la forma en que describe la manipulación del lenguaje se siente más vigente que cuando se escribió.',
    quotes: 'La guerra es la paz. La libertad es la esclavitud.',
    dateAdded: DateTime(2026, 6, 2),
  ),
  Book(
    title: 'Orgullo y prejuicio',
    author: 'Jane Austen',
    rating: 9.9,
    synopsis:
    'Sigue a Elizabeth Bennet y sus hermanas en la Inglaterra rural del siglo XIX, donde el matrimonio es la principal preocupación social. Su relación con el orgulloso Mr. Darcy pasa de la antipatía mutua a un romance que desafía los prejuicios de clase de ambos.',
    opinion:
    'El ingenio de los diálogos envejeció increíblemente bien; la tensión entre Elizabeth y Darcy sigue siendo de las mejores dinámicas románticas escritas.',
    quotes: 'Es una verdad universalmente reconocida que un hombre soltero y rico necesita una esposa.',
    dateAdded: DateTime(2026, 6, 5),
  ),
  Book(
    title: 'Cien años de soledad',
    author: 'Gabriel García Márquez',
    rating: 9.5,
    synopsis:
    'Siete generaciones de la familia Buendía viven en el pueblo ficticio de Macondo, mezclando realismo y fantasía hasta que el pueblo y la familia desaparecen juntos.',
    opinion:
    'Cuesta entrarle al inicio por los nombres repetidos, pero el realismo mágico se vuelve adictivo rápido.',
    quotes: 'La vida es la mejor cosa que se ha inventado.',
    dateAdded: DateTime(2026, 6, 8),
  ),
  Book(
    title: 'La sombra del viento',
    author: 'Carlos Ruiz Zafón',
    rating: 9.2,
    synopsis:
    'En la Barcelona de la posguerra, un joven encuentra un libro misterioso y se obsesiona con descubrir la historia de su autor desaparecido.',
    opinion:
    'La ambientación de Barcelona es casi un personaje más; de esas novelas que no quieres que terminen.',
    quotes: 'Cada libro tiene alma, el alma de quien lo escribió.',
    dateAdded: DateTime(2026, 6, 10),
  ),
  Book(
    title: 'El Principito',
    author: 'Antoine de Saint-Exupéry',
    rating: 9.0,
    synopsis:
    'Un piloto varado en el desierto conoce a un niño de un asteroide lejano, quien le cuenta sobre su rosa y lo que aprendió de los adultos.',
    opinion:
    'Cambia de significado según la edad en que lo leas; de niño es un cuento, de adulto una reflexión.',
    quotes: 'Lo esencial es invisible a los ojos.',
    dateAdded: DateTime(2026, 5, 28),
  ),
  Book(
    title: 'Memorias de Adriano',
    author: 'Marguerite Yourcenar',
    rating: 8.9,
    synopsis:
    'El emperador romano Adriano, ya anciano y enfermo, escribe una larga carta a su sucesor reflexionando sobre el poder, la guerra y la mortalidad.',
    opinion:
    'Densa, pero recompensa la paciencia; la voz del emperador se siente genuinamente sabia y cansada.',
    quotes: 'Aprender a morir es también aprender a vivir.',
    dateAdded: DateTime(2026, 5, 15),
  ),
  Book(
    title: 'Don Quijote de la Mancha',
    author: 'Miguel de Cervantes',
    rating: 8.7,
    synopsis:
    'Un hidalgo enloquecido por las novelas de caballería se convierte en caballero andante, viviendo aventuras absurdas junto a su fiel Sancho Panza.',
    opinion:
    'El humor sigue funcionando siglos después; es sorprendente lo moderna que se siente la relación entre los dos protagonistas.',
    quotes: 'Ladran, Sancho, señal de que cabalgamos.',
    dateAdded: DateTime(2026, 4, 20),
  ),
  Book(
    title: 'Fahrenheit 451',
    author: 'Ray Bradbury',
    rating: 8.5,
    synopsis:
    'En un futuro donde los libros están prohibidos, un bombero dedicado a quemarlos empieza a cuestionar su trabajo y a esconder los textos que debería destruir.',
    opinion:
    'Genera una sensación incómoda al ver cómo la prohibición de leer puede normalizarse poco a poco.',
    quotes: 'Sin bibliotecas, ¿qué nos queda? Ni pasado ni futuro.',
    dateAdded: DateTime(2026, 6, 18),
  ),
  Book(
    title: 'Los detectives salvajes',
    author: 'Roberto Bolaño',
    rating: 8.0,
    synopsis:
    'Dos poetas mexicanos buscan a una poeta desaparecida de los años 20, narrado por decenas de voces que cruzan México, Europa y África durante dos décadas.',
    opinion: 'Es desordenado a propósito y eso puede frustrar, pero la energía de los personajes compensa.',
    quotes: 'La poesía nunca se detiene, solo cambia de forma.',
    dateAdded: DateTime(2026, 6, 19),
  ),
  Book(
    title: 'Rayuela',
    author: 'Julio Cortázar',
    rating: 7.8,
    synopsis:
    'Narra la vida de Horacio Oliveira entre París y Buenos Aires, con una estructura experimental que permite leer los capítulos en distinto orden.',
    opinion:
    'La estructura puede sentirse como un reto innecesario, pero cuando conecta se vuelve una experiencia única.',
    quotes: 'Encontrar no era más que la consecuencia de buscar.',
    dateAdded: DateTime(2025, 12, 10),
  ),
  Book(
    title: 'Ulises',
    author: 'James Joyce',
    rating: 7.0,
    synopsis:
    'Recorre un solo día en la vida de Leopold Bloom por Dublín, en paralelo estructural con la Odisea de Homero.',
    opinion:
    'De las lecturas más exigentes que existen; se disfruta más como reto literario que como historia convencional.',
    quotes: 'Sí dijo sí quiero sí.',
    dateAdded: DateTime(2025, 11, 5),
  ),
];

String _formatearFecha(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

// ---------- PANTALLA DE BIENVENIDA ----------

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kIvory,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: kBurgundy.withValues(alpha: 0.08),
                    border: Border.all(color: kGold, width: 3),
                  ),
                  child: const Icon(Icons.auto_stories, size: 90, color: kBurgundy),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Mi Biblioteca Personal',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: kBurgundy,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Tu colección de lecturas, en un solo lugar',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontStyle: FontStyle.italic,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => const HomeShell()),
                      );
                    },
                    child: const Text('Biblioteca', style: TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------- SHELL CON NAVEGACIÓN (Estadísticas / Lista / Ranking) ----------

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;
  List<Book> _books = [];
  bool _cargando = true;

  static const _claveAlmacenamiento = 'mis_libros_guardados';
  static const _titulos = ['Estadísticas', 'Lista de Libros', 'Ranking de Lecturas'];

  @override
  void initState() {
    super.initState();
    _cargarLibros();
  }

  Future<void> _cargarLibros() async {
    final libros = librosBase();

    try {
      final prefs = await SharedPreferences.getInstance();
      final datos = prefs.getString(_claveAlmacenamiento);
      if (datos != null) {
        final lista = jsonDecode(datos) as List;
        final guardados = lista.map((e) => Book.fromJson(e as Map<String, dynamic>)).toList();
        for (final libro in guardados) {
          final yaExiste =
          libros.any((b) => b.title.toLowerCase() == libro.title.toLowerCase());
          if (!yaExiste) libros.add(libro);
        }
      }
    } catch (_) {
      // Si el almacenamiento falla, no pasa nada: igual tenemos los fijos.
    }

    if (mounted) {
      setState(() {
        _books = libros;
        _cargando = false;
      });
    }
  }

  Future<void> _guardarLibros() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lista = _books.map((b) => b.toJson()).toList();
      await prefs.setString(_claveAlmacenamiento, jsonEncode(lista));
    } catch (_) {
      // Si falla el guardado, los libros fijos del código siguen seguros igual.
    }
  }

  Future<void> _addBook() async {
    final nuevo = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (context) => const AddBookPage()),
    );
    if (nuevo != null) {
      setState(() => _books.add(nuevo));
      _guardarLibros();
    }
  }

  void _deleteBook(Book book) {
    setState(() => _books.remove(book));
    _guardarLibros();
  }

  void _updateBook(Book viejo, Book nuevo) {
    setState(() {
      final indice = _books.indexOf(viejo);
      if (indice != -1) {
        _books[indice] = nuevo;
      }
    });
    _guardarLibros();
  }

  @override
  Widget build(BuildContext context) {
    if (_cargando) {
      return const Scaffold(
        backgroundColor: kIvory,
        body: Center(child: CircularProgressIndicator(color: kBurgundy)),
      );
    }

    final pages = [
      StatsPage(books: _books),
      BookListPage(books: _books, onDelete: _deleteBook, onUpdate: _updateBook),
      RankingPage(books: _books, onUpdate: _updateBook),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(_titulos[_currentIndex])),
      body: pages[_currentIndex],
      floatingActionButton: _currentIndex == 1
          ? FloatingActionButton(
        onPressed: _addBook,
        child: const Icon(Icons.add),
      )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        backgroundColor: kIvory,
        indicatorColor: kGold.withValues(alpha: 0.35),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Estadísticas'),
          NavigationDestination(icon: Icon(Icons.menu_book), label: 'Lista'),
          NavigationDestination(icon: Icon(Icons.emoji_events), label: 'Ranking'),
        ],
      ),
    );
  }
}

// ---------- PANTALLA: ESTADÍSTICAS DINÁMICAS (estilo Nike Run Club) ----------

enum Periodo { semana, mes, anio, todo }

class StatsPage extends StatefulWidget {
  final List<Book> books;
  const StatsPage({super.key, required this.books});

  @override
  State<StatsPage> createState() => _StatsPageState();
}

class _StatsPageState extends State<StatsPage> {
  Periodo _periodo = Periodo.mes;

  static const _nombreMes = [
    'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio',
    'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre',
  ];
  static const _abreviaturaMes = ['E', 'F', 'M', 'A', 'M', 'J', 'J', 'A', 'S', 'O', 'N', 'D'];
  static const _abreviaturaDia = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

  bool _mismoDia(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  List<Book> _librosDelPeriodo() {
    final ahora = DateTime.now();
    switch (_periodo) {
      case Periodo.semana:
        final inicioSemana = DateTime(ahora.year, ahora.month, ahora.day)
            .subtract(Duration(days: ahora.weekday - 1));
        return widget.books.where((b) => !b.dateAdded.isBefore(inicioSemana)).toList();
      case Periodo.mes:
        return widget.books
            .where((b) => b.dateAdded.year == ahora.year && b.dateAdded.month == ahora.month)
            .toList();
      case Periodo.anio:
        return widget.books.where((b) => b.dateAdded.year == ahora.year).toList();
      case Periodo.todo:
        return widget.books;
    }
  }

  String _nombrePeriodo(Periodo p) => switch (p) {
    Periodo.semana => 'Sem.',
    Periodo.mes => 'Mes',
    Periodo.anio => 'Año',
    Periodo.todo => 'Todo',
  };

  String _etiquetaPeriodo() {
    final ahora = DateTime.now();
    return switch (_periodo) {
      Periodo.semana => 'Esta semana',
      Periodo.mes => '${_nombreMes[ahora.month - 1]} de ${ahora.year}',
      Periodo.anio => 'Año ${ahora.year}',
      Periodo.todo => 'Histórico completo',
    };
  }

  List<({String label, int count})> _datosGrafico() {
    final ahora = DateTime.now();
    switch (_periodo) {
      case Periodo.semana:
        final inicioSemana = DateTime(ahora.year, ahora.month, ahora.day)
            .subtract(Duration(days: ahora.weekday - 1));
        return List.generate(7, (i) {
          final dia = inicioSemana.add(Duration(days: i));
          final count = widget.books.where((b) => _mismoDia(b.dateAdded, dia)).length;
          return (label: _abreviaturaDia[i], count: count);
        });
      case Periodo.mes:
        return List.generate(5, (i) {
          final inicio = i * 7 + 1;
          final fin = (i + 1) * 7;
          final count = widget.books
              .where((b) =>
          b.dateAdded.year == ahora.year &&
              b.dateAdded.month == ahora.month &&
              b.dateAdded.day >= inicio &&
              b.dateAdded.day <= fin)
              .length;
          return (label: 'S${i + 1}', count: count);
        });
      case Periodo.anio:
        return List.generate(12, (i) {
          final count = widget.books
              .where((b) => b.dateAdded.year == ahora.year && b.dateAdded.month == i + 1)
              .length;
          return (label: _abreviaturaMes[i], count: count);
        });
      case Periodo.todo:
        if (widget.books.isEmpty) return [];
        final anios = widget.books.map((b) => b.dateAdded.year).toSet().toList()..sort();
        return anios
            .map((a) => (
        label: '$a',
        count: widget.books.where((b) => b.dateAdded.year == a).length,
        ))
            .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final librosPeriodo = _librosDelPeriodo();
    final total = librosPeriodo.length;
    final promedio = librosPeriodo.isEmpty
        ? 0.0
        : librosPeriodo.fold<double>(0, (s, b) => s + b.rating) / librosPeriodo.length;
    final autores = librosPeriodo.map((b) => b.author).toSet().length;

    final recientes = [...librosPeriodo]..sort((a, b) => b.dateAdded.compareTo(a.dateAdded));
    final ultimosCinco = recientes.take(5).toList();

    return Column(
      children: [
        // ---- Selector de periodo (pills, tipo Nike Run Club) ----
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 6),
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: kBurgundy.withValues(alpha: 0.15)),
            ),
            child: Row(
              children: Periodo.values.map((p) {
                final seleccionado = p == _periodo;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _periodo = p),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: seleccionado ? kBurgundy : Colors.transparent,
                        borderRadius: BorderRadius.circular(26),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        _nombrePeriodo(p),
                        style: TextStyle(
                          color: seleccionado ? kIvory : kBurgundy,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        // ---- Contenido dinámico ----
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
            children: [
              Text(
                _etiquetaPeriodo(),
                style: const TextStyle(fontSize: 15, color: Colors.black54),
              ),
              const SizedBox(height: 4),
              Text(
                '$total',
                style: const TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  color: kBurgundy,
                ),
              ),
              const Text(
                'libros agregados',
                style: TextStyle(fontSize: 15, color: Colors.black54),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  _Metrica(valor: '$total', etiqueta: 'Libros'),
                  _Metrica(valor: promedio.toStringAsFixed(1), etiqueta: 'Promedio'),
                  _Metrica(valor: '$autores', etiqueta: 'Autores'),
                ],
              ),
              const SizedBox(height: 28),
              _GraficoBarras(datos: _datosGrafico()),
              const SizedBox(height: 32),
              const Text(
                'Agregados recientemente',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: kBurgundy),
              ),
              const SizedBox(height: 12),
              if (ultimosCinco.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Text(
                    'Sin libros en este periodo.',
                    style: TextStyle(color: Colors.black45),
                  ),
                )
              else
                ...ultimosCinco.map((b) => Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    dense: true,
                    leading: const Icon(Icons.menu_book, color: kBurgundy),
                    title: Text(b.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${b.author} · ${_formatearFecha(b.dateAdded)}'),
                    trailing: Text(
                      b.rating.toStringAsFixed(1),
                      style: const TextStyle(fontWeight: FontWeight.bold, color: kBurgundy),
                    ),
                  ),
                )),
            ],
          ),
        ),
      ],
    );
  }
}

class _Metrica extends StatelessWidget {
  final String valor;
  final String etiqueta;
  const _Metrica({required this.valor, required this.etiqueta});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            valor,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: kBurgundy),
          ),
          Text(etiqueta, style: const TextStyle(fontSize: 13, color: Colors.black54)),
        ],
      ),
    );
  }
}

class _GraficoBarras extends StatelessWidget {
  final List<({String label, int count})> datos;
  const _GraficoBarras({required this.datos});

  @override
  Widget build(BuildContext context) {
    if (datos.isEmpty || datos.every((d) => d.count == 0)) {
      return Container(
        height: 140,
        alignment: Alignment.center,
        child: const Text('Sin datos para este periodo', style: TextStyle(color: Colors.black45)),
      );
    }
    final maxCount = datos.map((d) => d.count).reduce((a, b) => a > b ? a : b);

    return SizedBox(
      height: 160,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: datos.map((d) {
          final alturaBarra = maxCount == 0 ? 4.0 : (d.count / maxCount) * 110;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (d.count > 0)
                    Text(
                      '${d.count}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: kBurgundy,
                      ),
                    ),
                  const SizedBox(height: 4),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: alturaBarra < 4 ? 4 : alturaBarra,
                    decoration: BoxDecoration(
                      color: d.count > 0 ? kBurgundy : kBurgundy.withValues(alpha: 0.15),
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(d.label, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ---------- PANTALLA: LISTA DE LIBROS (orden alfabético) ----------

class BookListPage extends StatelessWidget {
  final List<Book> books;
  final void Function(Book) onDelete;
  final void Function(Book oldBook, Book newBook) onUpdate;
  const BookListPage({
    super.key,
    required this.books,
    required this.onDelete,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Tu biblioteca está vacía.\nToca + para agregar tu primer libro.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 17, color: Colors.black54),
          ),
        ),
      );
    }

    final ordenados = [...books]
      ..sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: ordenados.length,
      itemBuilder: (context, index) {
        final b = ordenados[index];
        return Dismissible(
          key: ValueKey('${b.title}-${b.dateAdded}'),
          direction: DismissDirection.endToStart,
          background: Container(
            decoration: BoxDecoration(
              color: Colors.red[700],
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 24),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (_) => onDelete(b),
          child: Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 6),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              leading: b.imageBase64.isNotEmpty
                  ? CircleAvatar(backgroundImage: MemoryImage(base64Decode(b.imageBase64)))
                  : CircleAvatar(
                backgroundColor: kBurgundy,
                foregroundColor: kIvory,
                child: Text(b.rating.toStringAsFixed(1)),
              ),
              title: Text(
                b.title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              subtitle: Text(b.author, style: const TextStyle(fontStyle: FontStyle.italic)),
              trailing: const Icon(Icons.chevron_right, color: kBurgundy),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookDetailPage(book: b, onUpdate: onUpdate),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// ---------- PANTALLA: RANKING ----------

class RankingPage extends StatelessWidget {
  final List<Book> books;
  final void Function(Book oldBook, Book newBook) onUpdate;
  const RankingPage({super.key, required this.books, required this.onUpdate});

  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) {
      return const Center(
        child: Text(
          'Aún no hay libros para clasificar.',
          style: TextStyle(fontSize: 17, color: Colors.black54),
        ),
      );
    }
    final ordenados = [...books]..sort((a, b) => b.rating.compareTo(a.rating));

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: ordenados.length,
      itemBuilder: (context, index) {
        final b = ordenados[index];
        final puesto = index + 1;
        final Color medalColor = switch (puesto) {
          1 => const Color(0xFFD4AF37),
          2 => const Color(0xFFB7B7B7),
          3 => const Color(0xFFAD8A56),
          _ => kBurgundy,
        };

        return Card(
          elevation: 3,
          margin: const EdgeInsets.symmetric(vertical: 6),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            leading: CircleAvatar(
              backgroundColor: medalColor,
              foregroundColor: Colors.white,
              child: Text('$puesto', style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
            title: Text(b.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(b.author, style: const TextStyle(fontStyle: FontStyle.italic)),
            trailing: Text(
              b.rating.toStringAsFixed(1),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: kBurgundy),
            ),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BookDetailPage(book: b, onUpdate: onUpdate),
              ),
            ),
          ),
        );
      },
    );
  }
}

// ---------- PANTALLA: DETALLE DEL LIBRO (acordeón desplegable + editar) ----------

class BookDetailPage extends StatefulWidget {
  final Book book;
  final void Function(Book oldBook, Book newBook) onUpdate;
  const BookDetailPage({super.key, required this.book, required this.onUpdate});

  @override
  State<BookDetailPage> createState() => _BookDetailPageState();
}

class _BookDetailPageState extends State<BookDetailPage> {
  // null = nada desplegado. 0 = sinopsis, 1 = opinión, 2 = frases.
  int? _seccionExpandida;

  void _alternar(int indice) {
    setState(() {
      _seccionExpandida = _seccionExpandida == indice ? null : indice;
    });
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;
    return Scaffold(
      appBar: AppBar(
        title: Text(book.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Editar libro',
            onPressed: () async {
              final editado = await Navigator.push<Book>(
                context,
                MaterialPageRoute(builder: (context) => AddBookPage(libroExistente: book)),
              );
              if (editado != null) {
                widget.onUpdate(book, editado);
                if (context.mounted) Navigator.pop(context);
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (book.imageBase64.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.memory(
                  base64Decode(book.imageBase64),
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
            ],
            Text(
              book.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: kBurgundy),
            ),
            const SizedBox(height: 4),
            Text(
              book.author,
              style: const TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.star, color: kGold, size: 20),
                const SizedBox(width: 4),
                Text(
                  '${book.rating.toStringAsFixed(1)} / 10',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _SeccionExpandible(
              icono: Icons.menu_book,
              titulo: 'Sinopsis',
              contenido: book.synopsis,
              expandido: _seccionExpandida == 0,
              onTap: () => _alternar(0),
            ),
            _SeccionExpandible(
              icono: Icons.edit_note,
              titulo: 'Opinión personal',
              contenido: book.opinion,
              expandido: _seccionExpandida == 1,
              onTap: () => _alternar(1),
            ),
            _SeccionExpandible(
              icono: Icons.format_quote,
              titulo: 'Frases favoritas',
              contenido: book.quotes,
              expandido: _seccionExpandida == 2,
              onTap: () => _alternar(2),
            ),
          ],
        ),
      ),
    );
  }
}

class _SeccionExpandible extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final String contenido;
  final bool expandido;
  final VoidCallback onTap;

  const _SeccionExpandible({
    required this.icono,
    required this.titulo,
    required this.contenido,
    required this.expandido,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kBurgundy.withValues(alpha: 0.2)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Icon(icono, color: kBurgundy),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      titulo,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: kBurgundy,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: expandido ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(Icons.expand_more, color: kBurgundy),
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 220),
            crossFadeState: expandido ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            firstChild: const SizedBox(width: double.infinity, height: 0),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  contenido.isEmpty ? 'No se agregó información en esta sección.' : contenido,
                  style: const TextStyle(fontSize: 15, height: 1.5),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- PANTALLA: AGREGAR / EDITAR LIBRO ----------

class AddBookPage extends StatefulWidget {
  final Book? libroExistente; // si viene lleno, es modo edición
  const AddBookPage({super.key, this.libroExistente});

  @override
  State<AddBookPage> createState() => _AddBookPageState();
}

class _AddBookPageState extends State<AddBookPage> {
  final _formKey = GlobalKey<FormState>();
  final _tituloCtrl = TextEditingController();
  final _autorCtrl = TextEditingController();
  final _calificacionCtrl = TextEditingController();
  final _sinopsisCtrl = TextEditingController();
  final _opinionCtrl = TextEditingController();
  final _frasesCtrl = TextEditingController();
  String? _imagenBase64;
  bool _buscando = false;

  @override
  void initState() {
    super.initState();
    final libro = widget.libroExistente;
    if (libro != null) {
      _tituloCtrl.text = libro.title;
      _autorCtrl.text = libro.author;
      _calificacionCtrl.text = libro.rating.toString();
      _sinopsisCtrl.text = libro.synopsis;
      _opinionCtrl.text = libro.opinion;
      _frasesCtrl.text = libro.quotes;
      _imagenBase64 = libro.imageBase64.isNotEmpty ? libro.imageBase64 : null;
    }
  }

  @override
  void dispose() {
    _tituloCtrl.dispose();
    _autorCtrl.dispose();
    _calificacionCtrl.dispose();
    _sinopsisCtrl.dispose();
    _opinionCtrl.dispose();
    _frasesCtrl.dispose();
    super.dispose();
  }

  // ---- Búsqueda automática usando la API pública de Open Library (sin llave, sin cuota) ----
  Future<void> _buscarInfoAutomatica() async {
    final titulo = _tituloCtrl.text.trim();
    if (titulo.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escribe primero el título del libro')),
      );
      return;
    }

    setState(() => _buscando = true);

    try {
      final query = Uri.encodeComponent(titulo);
      final url = Uri.parse('https://openlibrary.org/search.json?title=$query&limit=1');
      final respuesta = await http.get(url).timeout(const Duration(seconds: 10));

      if (respuesta.statusCode == 200) {
        final datos = jsonDecode(respuesta.body) as Map<String, dynamic>;
        final docs = datos['docs'] as List?;

        if (docs == null || docs.isEmpty) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('No se encontró información para ese título')),
            );
          }
        } else {
          final info = docs[0] as Map<String, dynamic>;
          bool encontroAlgo = false;

          if (_autorCtrl.text.isEmpty && info['author_name'] != null) {
            _autorCtrl.text = (info['author_name'] as List).join(', ');
            encontroAlgo = true;
          }

          if (_sinopsisCtrl.text.isEmpty) {
            final primeraFrase = info['first_sentence'];
            String? texto;
            if (primeraFrase is String) {
              texto = primeraFrase;
            } else if (primeraFrase is List && primeraFrase.isNotEmpty) {
              texto = primeraFrase.first.toString();
            }
            if (texto != null && texto.isNotEmpty) {
              _sinopsisCtrl.text = texto;
              encontroAlgo = true;
            }
          }

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  encontroAlgo
                      ? 'Información encontrada y agregada ✓'
                      : 'Se encontró el libro, pero sin datos adicionales disponibles',
                ),
              ),
            );
          }
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('No se pudo conectar (código ${respuesta.statusCode})')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error de conexión: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _buscando = false);
    }
  }

  Future<void> _seleccionarImagen() async {
    final picker = ImagePicker();
    final archivo = await picker.pickImage(source: ImageSource.gallery, imageQuality: 70);
    if (archivo != null) {
      final bytes = await archivo.readAsBytes();
      setState(() => _imagenBase64 = base64Encode(bytes));
    }
  }

  void _quitarImagen() {
    setState(() => _imagenBase64 = null);
  }

  void _guardar() {
    if (_formKey.currentState!.validate()) {
      final resultado = Book(
        title: _tituloCtrl.text,
        author: _autorCtrl.text,
        rating: double.parse(_calificacionCtrl.text),
        synopsis: _sinopsisCtrl.text,
        opinion: _opinionCtrl.text,
        quotes: _frasesCtrl.text,
        imageBase64: _imagenBase64 ?? '',
        dateAdded: widget.libroExistente?.dateAdded, // conserva la fecha original si se edita
      );
      Navigator.pop(context, resultado);
    }
  }

  @override
  Widget build(BuildContext context) {
    final esEdicion = widget.libroExistente != null;
    return Scaffold(
      appBar: AppBar(title: Text(esEdicion ? 'Editar libro' : 'Agregar libro')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Container(
                height: 150,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: kBurgundy.withValues(alpha: 0.25)),
                ),
                child: _imagenBase64 == null
                    ? GestureDetector(
                  onTap: _seleccionarImagen,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.add_photo_alternate, size: 36, color: kBurgundy),
                      SizedBox(height: 8),
                      Text(
                        'Agregar portada (opcional)',
                        style: TextStyle(color: kBurgundy),
                      ),
                    ],
                  ),
                )
                    : Stack(
                  fit: StackFit.expand,
                  children: [
                    GestureDetector(
                      onTap: _seleccionarImagen,
                      child: Image.memory(
                        base64Decode(_imagenBase64!),
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 6,
                      right: 6,
                      child: GestureDetector(
                        onTap: _quitarImagen,
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: const BoxDecoration(
                            color: Colors.black54,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.close, color: Colors.white, size: 18),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _tituloCtrl,
                decoration: const InputDecoration(labelText: 'Título del libro'),
                validator: (v) => (v == null || v.isEmpty) ? 'Ingresa el título' : null,
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _buscando ? null : _buscarInfoAutomatica,
                  icon: _buscando
                      ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2, color: kBurgundy),
                  )
                      : const Icon(Icons.search, color: kBurgundy),
                  label: Text(
                    _buscando ? 'Buscando...' : 'Buscar info automática (Open Library)',
                    style: const TextStyle(color: kBurgundy),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: kBurgundy),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _autorCtrl,
                decoration: const InputDecoration(labelText: 'Autor'),
                validator: (v) => (v == null || v.isEmpty) ? 'Ingresa el autor' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _calificacionCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Calificación (0 a 10)',
                  helperText: 'Ejemplo: 8.5',
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Ingresa una calificación';
                  final n = double.tryParse(v);
                  if (n == null) return 'Usa solo números';
                  if (n < 0 || n > 10) return 'Debe estar entre 0 y 10';
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _sinopsisCtrl,
                decoration: const InputDecoration(labelText: 'Sinopsis (opcional)'),
                maxLines: 4,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _opinionCtrl,
                decoration: const InputDecoration(labelText: 'Opinión personal (opcional)'),
                maxLines: 4,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _frasesCtrl,
                decoration: const InputDecoration(labelText: 'Frases favoritas (opcional)'),
                maxLines: 4,
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: _guardar,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(esEdicion ? 'Guardar cambios' : 'Guardar libro'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}