import 'package:ims/core/database/category_db.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:uuid/uuid.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();
  static Database? _database;
  final uuid = const Uuid();

  Future<Database> get database async {
    if(_database != null) return _database!;
    return _database = await initDatabase();
  }

  Future<Database> initDatabase() async{
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'inventory.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: createTables,
    );
  }

  Future createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE categories (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        parent_id TEXT,
        icon TEXT NOT NULL DEFAULT '📦',
        color_index INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL
      )
      ''');

    db.execute('''
      CREATE TABLE items (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT,
        category_id TEXT,
        image_path TEXT,
        quantity INTEGER NOT NULL DEFAULT 0,
        min_quantity INTEGER,
        price REAL,
        location TEXT,
        barcode TEXT,
        notes TEXT,
        custom_fields TEXT NOT NULL DEFAULT '',
        tags TEXT NOT NULL DEFAULT '',
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
      )
      ''');
    {
      await db.execute('''
      CREATE TABLE categories (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        parent_id TEXT,
        icon TEXT NOT NULL DEFAULT '📦',
        color_index INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL
      )
      ''');

      db.execute('''
      CREATE TABLE items (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT,
        category_id TEXT,
        image_path TEXT,
        quantity INTEGER NOT NULL DEFAULT 0,
        min_quantity INTEGER,
        price REAL,
        location TEXT,
        barcode TEXT,
        notes TEXT,
        custom_fields TEXT NOT NULL DEFAULT '',
        tags TEXT NOT NULL DEFAULT '',
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
      )
      ''');

      // Create indexes for fast search
      await db.execute('CREATE INDEX idx_items_category ON items(category_id)');
      await db.execute('CREATE INDEX idx_items_barcode ON items(barcode)');
      await db.execute('CREATE INDEX idx_items_name ON items(name)');

    }
    }

}