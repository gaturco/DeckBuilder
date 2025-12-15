import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('decks.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const intType = 'INTEGER NOT NULL';

    // Tabela de Decks
    await db.execute('''
      CREATE TABLE decks (
        id $idType,
        name $textType,
        format TEXT,
        identity_color TEXT,
        created_at $textType,
        updated_at $textType
      )
    ''');

    // Tabela de Cartas (cache local)
    await db.execute('''
      CREATE TABLE cards (
        id TEXT PRIMARY KEY,
        name $textType,
        image_uri TEXT,
        type_line TEXT,
        price_usd REAL,
        price_eur REAL,
        last_price_update TEXT
      )
    ''');

    // Tabela de Junção Deck-Cartas
    await db.execute('''
      CREATE TABLE deck_cards (
        deck_id $intType,
        card_id TEXT NOT NULL,
        quantity $intType,
        board_type $textType,
        FOREIGN KEY (deck_id) REFERENCES decks (id) ON DELETE CASCADE,
        FOREIGN KEY (card_id) REFERENCES cards (id),
        PRIMARY KEY (deck_id, card_id, board_type)
      )
    ''');
  }

  // Aqui adicionaremos métodos para inserir, buscar e deletar decks/cartas.
  // Ex: Future<int> createDeck(String name) { ... }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
