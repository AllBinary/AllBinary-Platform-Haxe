/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package org.allbinary.data.tables.category;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.category.Category;
import org.allbinary.business.category.CategoryData;
import org.allbinary.business.category.CategoryFactoryInterface;
import org.allbinary.business.init.db.InventoryDbInitInfo;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlBean;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class CategoryEntity extends AbSqlBean implements CategoryEntityInterface {
    public var logUtil_CategoryEntity : LogUtil;
    public var tableName_CategoryEntity : String = "categories";
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(CategoryEntity);
        if (args.length == 1) {
            final categoryFactoryInterface : CategoryFactoryInterface = args[0];
            super(new InventoryDbInitInfo());
        this.logUtil_CategoryEntity = LogUtil.getInstance();
            this._newCategoryEntity0(categoryFactoryInterface);
        }
        else if (args.length == 0) {
            super(new InventoryDbInitInfo());
        this.logUtil_CategoryEntity = LogUtil.getInstance();
            this._newCategoryEntity1();
        }
    }

    private function _newCategoryEntity0(categoryFactoryInterface : CategoryFactoryInterface) : Void {
        this.setTableName(this.tableName_CategoryEntity);
    }

    private function _newCategoryEntity1() : Void {
        this.setTableName(this.tableName_CategoryEntity);
    }

    public override function insert(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], Category))) {
            this.insert_Category(args[0]);
            return null;
        }
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], BasicArrayList))) {
            this.insert_BasicArrayList(args[0]);
            return null;
        }
        return super.insert(...args);
    }

    public function insert_Category(category : Category) : Void {
        try {
            var categoryVector : BasicArrayList = category.toVector();
            var values : BasicArrayList = new BasicArrayListD();
            values.add(categoryVector.get(0));
            values.add(categoryVector.get(1));
            super.insert_BasicArrayList(values);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_CategoryEntity.putF(this.commonStrings.SUCCESS, this, INSERT);
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_CategoryEntity.put(this.commonStrings.FAILURE, this, INSERT, e);
            }
        }
    }

    public function delete(value : String) : Void {
        try {
            super.deleteWhere(CategoryData.getInstance().NAME, value);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_CategoryEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete);
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_CategoryEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e);
            }
        }
    }

    public function createTableStatement() : String {
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append(this.tableName_CategoryEntity);
        stringBuffer.append(this.sqlStrings.START);
        stringBuffer.append(CategoryData.getInstance().NAME);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(CategoryData.getInstance().LEVEL);
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append(CategoryData.getInstance().NAME);
        stringBuffer.append(this.sqlStrings.END);
        return Std.string(stringBuffer);
    }

    public override function createTable(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.createTable_();
        }
        return super.createTable(...args);
    }

    public function createTable_() : String {
        return super.createTable(this.createTableStatement());
    }

    public function update(updatedValues : HashMap<Dynamic, Dynamic>) : Void {
        super.updateWhere(CategoryData.getInstance().NAME, (cast updatedValues.get(CategoryData.getInstance().NAME) : String), updatedValues);
    }

    public override function dropTable() : String {
        return super.dropTable();
    }

    public override function insert_BasicArrayList(values : BasicArrayList) : Void {
        super.insert_BasicArrayList(values);
    }

}

