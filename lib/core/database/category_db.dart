import 'package:ims/data/models/category_model.dart';
import 'package:sqflite/sqflite.dart';
import 'database_helper.dart';
import 'package:uuid/uuid.dart';

class CategoryDb {

  Future<Database> get database async => await DatabaseHelper().database;

  Future<CategoryModel> createCategory(CategoryModel category) async {
    final db = await database;
    final cat = CategoryModel(
        id: const Uuid().v4(),
        name: category.name,
        parentId: category.parentId,
        icon: category.icon,
        colorIndex: category.colorIndex,
    );
      await db.insert('categories', cat.toMap());
      return cat;
  }

  // Get all categories
  Future<List<CategoryModel>> getCategories({String? parentId}) async{
    final db = await database;
    final List<Map<String,dynamic>> maps;
    if(parentId == null){
      maps = await db.query('categories', where: 'parent_id = NULL', orderBy: 'name ASC');
    } else {
      maps = await db.query('categories', where: 'parent_id = ?', whereArgs: [parentId], orderBy: 'name ASC');
    }
    return maps.map((e) => CategoryModel.fromMap(e)).toList();
    }

    // Get category by id
    Future<CategoryModel?> getCategoryById(String id)async{
    final db = await database;
      final maps = await db.query('categories', where: 'id = ?', whereArgs: [id]);
       if(maps.isNotEmpty) return null;
        return CategoryModel.fromMap(maps.first);
  }

  // Update category
   Future<void> updateCategory(CategoryModel category) async{
    final db = await database;
    await db.update('categories',category.toMap(), where: 'id = ?', whereArgs: [category.id]);
   }


   // Delete category
    Future<void> deleteCategory(String id) async{
    final db = await database;
    await db.delete('categories', where: 'id = ?', whereArgs: [id]);
    }


}

