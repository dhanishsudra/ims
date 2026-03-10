import 'package:ims/core/database/database_helper.dart';
import 'package:ims/data/models/item_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';

class ItemDb {

 Future<Database> get database async => await DatabaseHelper().database;

 Future<ItemModel> createItem(ItemModel item) async{
   final db = await database;
   final newItem = item.copyWith(id: const Uuid().v4());
   await db.insert('items', newItem.toJson());
   return newItem;
 }

 Future<List<ItemModel>> getItems({
   String? categoryId,
   String? searchQuery,
   String sortBy = 'updated_at',
   bool sortDesc = true,
}) async{

 }

}