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
package org.allbinary.data.tables.user.commerce.inventory.item.groups;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.entry.EntryData;
import org.allbinary.business.init.db.InventoryDbInitInfo;
import org.allbinary.business.user.commerce.inventory.item.BasicItemData;
import org.allbinary.business.user.commerce.inventory.item.group.BasicGroupItemData;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlBean;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class BasicGroupItemsEntity extends AbSqlBean implements BasicGroupItemsEntityInterface {
    public final logUtil_BasicGroupItemsEntity : LogUtil;
    public final basicItemData : BasicItemData;
    public final tableName_BasicGroupItemsEntity : String = "basicgroupeditems";
    public function new() {
        super(new InventoryDbInitInfo());
        this.logUtil_BasicGroupItemsEntity = LogUtil.getInstance();
        this.basicItemData = BasicItemData.getInstance();
        this.setTableName(this.tableName_BasicGroupItemsEntity);
    }

    public override function insert_BasicArrayList(values : BasicArrayList) : Void {
        try {
            super.insert_BasicArrayList(values);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_BasicGroupItemsEntity.putF(this.commonStrings.SUCCESS, this, INSERT);
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_BasicGroupItemsEntity.put(this.commonStrings.FAILURE, this, INSERT, e);
            }
        }
    }

    public function delete(value : String) : Void {
        try {
            super.deleteWhere(basicItemData.ID, value);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_BasicGroupItemsEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete);
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_BasicGroupItemsEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e);
            }
        }
    }

    public function createTableStatement() : String {
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(tableName_BasicGroupItemsEntity).append(this.sqlStrings.START).append(basicItemData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicGroupItemData.ITEM_ONE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_TWO).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_THREE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_FOUR).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_FIVE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_SIX).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_SEVEN).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_EIGHT).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_NINE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicGroupItemData.ITEM_TEN).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(basicItemData.ID).append(this.sqlStrings.END);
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
        super.updateWhere(basicItemData.ID, (cast updatedValues.get(basicItemData.ID) : String), updatedValues);
    }

    public override function dropTable() : String {
        return super.dropTable();
    }

}

