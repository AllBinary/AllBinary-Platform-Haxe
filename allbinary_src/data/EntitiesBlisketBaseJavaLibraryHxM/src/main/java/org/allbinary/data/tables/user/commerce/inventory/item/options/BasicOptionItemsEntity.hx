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
package org.allbinary.data.tables.user.commerce.inventory.item.options;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.entry.EntryData;
import org.allbinary.business.init.db.InventoryDbInitInfo;
import org.allbinary.business.user.commerce.inventory.item.BasicItemData;
import org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlBean;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class BasicOptionItemsEntity extends AbSqlBean implements BasicOptionItemsEntityInterface {
    public final logUtil_BasicOptionItemsEntity : LogUtil;
    public final basicItemData : BasicItemData;
    public final tableName_BasicOptionItemsEntity : String = "basicoptionitems";
    public function new() {
        super(new InventoryDbInitInfo());
        this.logUtil_BasicOptionItemsEntity = LogUtil.getInstance();
        this.basicItemData = BasicItemData.getInstance();
        this.setTableName(this.tableName_BasicOptionItemsEntity);
    }

    public override function insert_BasicArrayList(values : BasicArrayList) : Void {
        try {
            super.insert_BasicArrayList(values);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_BasicOptionItemsEntity.putF(this.commonStrings.SUCCESS, this, INSERT);
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_BasicOptionItemsEntity.put(this.commonStrings.FAILURE, this, INSERT, e);
            }
        }
    }

    public function delete(value : String) : Void {
        try {
            super.deleteWhere(basicItemData.ID, value);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_BasicOptionItemsEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete);
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_BasicOptionItemsEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e);
            }
        }
    }

    public function createTableStatement() : String {
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(tableName_BasicOptionItemsEntity).append(this.sqlStrings.START).append(basicItemData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append(BasicOptionItemData.OPTION_ONE_TITLE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.DEFAULT_OPTION_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.DEFAULT_OPTION_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(BasicOptionItemData.OPTION_ONE_ONE_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_ONE_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_TWO_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_TWO_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_THREE_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_THREE_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_FOUR_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_FOUR_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_FIVE_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_FIVE_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_SIX_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_SIX_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_SEVEN_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_SEVEN_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_EIGHT_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_EIGHT_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_NINE_ITEM).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData.OPTION_ONE_NINE_VALUE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(basicItemData.ID).append(this.sqlStrings.END);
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

