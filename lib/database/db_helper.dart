
import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import '../models/gabin_product.dart';

class DBHelper {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();

    await _insertInitialProducts(_database!);

    return _database!;
  }

  static Future<Database> _initDatabase() async {
    if (kIsWeb) {
      databaseFactory = databaseFactoryFfiWeb;

      return await databaseFactory.openDatabase(
        'gabin_sweetie.db',
        options: OpenDatabaseOptions(
          version: 2,
          onCreate: (db, version) async {
            await _createTables(db);
          },
          onUpgrade: (db, oldVersion, newVersion) async {
            await db.delete('products');
          },
        ),
      );
    }

    if (defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.linux) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    final directory = await getDatabasesPath();
    final dbPath = join(directory, 'gabin_sweetie.db');

    return await openDatabase(
      dbPath,
      version: 2,
      onCreate: (db, version) async {
        await _createTables(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        await db.delete('products');
      },
    );
  }

  static Future<void> _createTables(Database db) async {
    await db.execute('''
      CREATE TABLE products (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        flavorCategory TEXT NOT NULL,
        price INTEGER NOT NULL,
        stock INTEGER NOT NULL,
        imagePath TEXT NOT NULL
      )
    ''');
  }

  // Memasukkan lima produk awal jika tabel kosong.
  static Future<void> _insertInitialProducts(Database db) async {
    final result = await db.rawQuery(
      'SELECT COUNT(*) AS total FROM products',
    );

    final total = result.first['total'] as int;

    if (total == 0) {
      await db.transaction((txn) async {
        for (final product in initialGabinProducts) {
          await txn.insert(
            'products',
            {
              'id': product.id,
              'name': product.name,
              'flavorCategory': product.flavorCategory,
              'price': product.price,
              'stock': product.stock,
              'imagePath': product.imagePath,
            },
            conflictAlgorithm: ConflictAlgorithm.ignore,
          );
        }
      });
    }
  }

  // Mengambil semua produk.
  static Future<List<GabinProduct>> getProducts() async {
    final db = await database;
    final result = await db.query('products');

    return result.map((item) {
      return GabinProduct(
        id: item['id'] as String,
        name: item['name'] as String,
        flavorCategory: item['flavorCategory'] as String,
        price: item['price'] as int,
        stock: item['stock'] as int,
        imagePath: item['imagePath'] as String,
      );
    }).toList();
  }

  // Menambahkan produk.
  static Future<int> insertProduct(GabinProduct product) async {
    final db = await database;

    return await db.insert(
      'products',
      {
        'id': product.id,
        'name': product.name,
        'flavorCategory': product.flavorCategory,
        'price': product.price,
        'stock': product.stock,
        'imagePath': product.imagePath,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Mengedit produk.
  static Future<int> updateProduct(GabinProduct product) async {
    final db = await database;

    return await db.update(
      'products',
      {
        'name': product.name,
        'flavorCategory': product.flavorCategory,
        'price': product.price,
        'stock': product.stock,
        'imagePath': product.imagePath,
      },
      where: 'id = ?',
      whereArgs: [product.id],
    );
  }

  // Menghapus produk.
  static Future<int> deleteProduct(String id) async {
    final db = await database;

    return await db.delete(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
