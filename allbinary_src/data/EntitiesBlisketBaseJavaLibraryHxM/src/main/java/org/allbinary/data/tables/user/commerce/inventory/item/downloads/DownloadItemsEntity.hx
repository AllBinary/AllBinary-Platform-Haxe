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
package org.allbinary.data.tables.user.commerce.inventory.item.downloads;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.entry.EntryData;
import org.allbinary.business.init.db.InventoryDbInitInfo;
import org.allbinary.business.user.commerce.inventory.item.BasicItemData;
import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData;
import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlBean;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class DownloadItemsEntity extends AbSqlBean implements DownloadItemsEntityInterface {
    public final logUtil_DownloadItemsEntity : LogUtil;
    public final basicItemData : BasicItemData;
    public final tableName_DownloadItemsEntity : String = "downloaditems";
    public function new() {
        super(new InventoryDbInitInfo());
        this.logUtil_DownloadItemsEntity = LogUtil.getInstance();
        this.basicItemData = BasicItemData.getInstance();
        this.setTableName(this.tableName_DownloadItemsEntity);
    }

    public override function insert_BasicArrayList(values : BasicArrayList) : Void {
        try {
            super.insert_BasicArrayList(values);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_DownloadItemsEntity.putF(this.commonStrings.SUCCESS, this, INSERT);
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_DownloadItemsEntity.put(this.commonStrings.FAILURE, this, INSERT, e);
            }
        }
    }

    public function delete(value : String) : Void {
        try {
            super.deleteWhere(DownloadItemData.ID, value);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_DownloadItemsEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete);
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_DownloadItemsEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e);
            }
        }
    }

    public function update(updatedValues : HashMap<Dynamic, Dynamic>) : Void {
        super.updateWhere(DownloadItemData.ID, (cast updatedValues.get(DownloadItemData.ID) : String), updatedValues);
    }

    public function getForItem(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.getForItem_String(args[0]);
        }
        if (args.length == 2) {
            return this.getForItem_String_String(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getForItem");
    }

    public function getForItem_String(id : String) : BasicArrayList {
        var returnVector : BasicArrayList = new BasicArrayListD();
        var keysAndValues : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        keysAndValues.put(basicItemData.ID, id);
        var vector : BasicArrayList = super.getRows(keysAndValues);
        final size : Int = vector.size();
        for (index in 0...size) {
            var hashMap : HashMap<Dynamic, Dynamic> = (cast vector.get(index) : HashMap<Dynamic, Dynamic>);
            returnVector.add(new DownloadableItem(hashMap));
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
            this.logUtil_DownloadItemsEntity.putF("Found: " + size, this, "getForItem");
        }
        return returnVector;
    }

    public function getForItem_String_String(id : String, downloadItemId : String) : BasicArrayList {
        var returnVector : BasicArrayList = new BasicArrayListD();
        var keysAndValues : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        keysAndValues.put(basicItemData.ID, id);
        keysAndValues.put(DownloadItemData.ID, downloadItemId);
        var vector : BasicArrayList = super.getRows(keysAndValues);
        final size : Int = vector.size();
        for (index in 0...size) {
            var hashMap : HashMap<Dynamic, Dynamic> = (cast vector.get(index) : HashMap<Dynamic, Dynamic>);
            returnVector.add(new DownloadableItem(hashMap));
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
            this.logUtil_DownloadItemsEntity.putF("Found: " + size, this, "getForItem");
        }
        return returnVector;
    }

    public function createTableStatement() : String {
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(tableName_DownloadItemsEntity).append(this.sqlStrings.START).append(DownloadItemData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(basicItemData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().ENABLE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData.SPECIAL_NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData.VERSION).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData.CHANGES).append(this.sqlTypeStrings.BLOB_NOT_NULL).append(DownloadItemData.SYSTEM).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData.PLATFORM).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData.LICENSE_FILE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(DownloadItemData.FILE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData.SIZE).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(DownloadItemData.VALID_TIME).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(DownloadItemData.RETRIES).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(DownloadItemData.ID).append(this.sqlStrings.END);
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

    public override function dropTable() : String {
        return super.dropTable();
    }

}

