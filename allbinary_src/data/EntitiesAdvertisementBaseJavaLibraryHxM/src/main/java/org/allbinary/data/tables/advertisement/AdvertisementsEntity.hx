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
package org.allbinary.data.tables.advertisement;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.DynamicObjectData;
import org.allbinary.business.advertisement.AdvertisementData;
import org.allbinary.business.advertisement.AdvertisementInterface;
import org.allbinary.business.context.modules.storefront.StoreFrontData;
import org.allbinary.business.entry.EntryData;
import org.allbinary.business.init.db.UserDbInitInfo;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlBean;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class AdvertisementsEntity extends AbSqlBean implements AdvertisementsEntityInterface {
    public final logUtil_AdvertisementsEntity : LogUtil;
    public final tableName_AdvertisementsEntity : String = "advertisements";
    private final _INDEX : String = "_index";
    public function new() {
        super(new UserDbInitInfo());
        this.logUtil_AdvertisementsEntity = LogUtil.getInstance();
        this.setTableName(this.tableName_AdvertisementsEntity);
    }

    public function delete(value : String) : Void {
        try {
            super.deleteWhere(EntryData.getInstance().ID, value);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_AdvertisementsEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete);
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_AdvertisementsEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e);
            }
        }
    }

    public function get(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.get_String(args[0]);
        }
        if (args.length == 2) {
            return this.get_String_String(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: get");
    }

    public function get_String(storeName : String) : BasicArrayList {
        var keysAndValues : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
        var hashMapVector : BasicArrayList = super.getRows(keysAndValues);
        var vector : BasicArrayList = new BasicArrayListD();
        final size : Int = hashMapVector.size();
        for (index in 0...size) {
            var hashMap : HashMap<Dynamic, Dynamic> = (cast hashMapVector.get(index) : HashMap<Dynamic, Dynamic>);
        }
        return vector;
    }

    public function get_String_String(storeName : String, advertismentName : String) : AdvertisementInterface {
        var keysAndValues : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
        keysAndValues.put(AdvertisementData.getInstance().NAME, advertismentName);
        var hashMap : HashMap<Dynamic, Dynamic> = super.getRow(keysAndValues);
        return null;
    }

    public function createTableStatement() : String {
        var advertisementData : AdvertisementData = AdvertisementData.getInstance();
        final stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append(this.getTableName()).append(this.sqlStrings.START).append(advertisementData.NAME).append(_INDEX).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(advertisementData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(StoreFrontData.getInstance().NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementData.DESCRIPTION).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(DynamicObjectData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(advertisementData.NAME).append(this.sqlStrings.END);
        return Std.string(stringBuffer);
    }

    public override function createTable(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.createTable_();
        }
        return super.createTable(...args);
    }

    public function createTable_() : String {
        var returnStr : String = super.createTable(this.createTableStatement());
        return returnStr;
    }

    public function update(updatedValues : HashMap<Dynamic, Dynamic>) : Void {
        super.updateWhere(EntryData.getInstance().ID, (cast updatedValues.get(EntryData.getInstance().ID) : String), updatedValues);
    }

    public override function dropTable() : String {
        return super.dropTable();
    }

    public override function insert_BasicArrayList(values : BasicArrayList) : Void {
        super.insert_BasicArrayList(values);
    }

}

