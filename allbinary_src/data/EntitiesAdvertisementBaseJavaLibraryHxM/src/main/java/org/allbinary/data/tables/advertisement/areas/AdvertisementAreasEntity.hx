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
package org.allbinary.data.tables.advertisement.areas;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.advertisement.area.AdvertisementArea;
import org.allbinary.business.advertisement.area.AdvertisementAreaData;
import org.allbinary.business.advertisement.area.AdvertisementAreaInterface;
import org.allbinary.business.advertisement.campaign.AdvertisementCampaignData;
import org.allbinary.business.context.modules.storefront.StoreFrontData;
import org.allbinary.business.entry.EntryData;
import org.allbinary.business.init.db.UserDbInitInfo;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlBean;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class AdvertisementAreasEntity extends AbSqlBean implements AdvertisementAreasEntityInterface {
    public final logUtil_AdvertisementAreasEntity : LogUtil;
    public final tableName_AdvertisementAreasEntity : String = "advertisements";
    public function new() {
        super(new UserDbInitInfo());
        this.logUtil_AdvertisementAreasEntity = LogUtil.getInstance();
        this.setTableName(this.tableName_AdvertisementAreasEntity);
    }

    public function delete(value : String) : Void {
        try {
            super.deleteWhere(EntryData.getInstance().ID, value);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_AdvertisementAreasEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete);
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_AdvertisementAreasEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e);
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

    // throws Exception
    public function get_String(storeName : String) : BasicArrayList {
        var keysAndValues : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
        var hashMapVector : BasicArrayList = super.getRows(keysAndValues);
        var vector : BasicArrayList = new BasicArrayListD();
        final size : Int = hashMapVector.size();
        for (index in 0...size) {
            var hashMap : HashMap<Dynamic, Dynamic> = (cast hashMapVector.get(index) : HashMap<Dynamic, Dynamic>);
            if (hashMap != null) {
                vector.add((cast new AdvertisementArea(hashMap) : AdvertisementAreaInterface));
            }
        }
        return vector;
    }

    // throws Exception
    public function get_String_String(storeName : String, advertisementAreaName : String) : AdvertisementAreaInterface {
        var keysAndValues : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
        keysAndValues.put(AdvertisementAreaData.getInstance().NAME, advertisementAreaName);
        var hashMap : HashMap<Dynamic, Dynamic> = super.getRow(keysAndValues);
        if (hashMap != null) {
            return (cast new AdvertisementArea(hashMap) : AdvertisementAreaInterface);
        } else {
            return null;
        }
    }

    public function createTableStatement() : String {
        var advertisementAreaData : AdvertisementAreaData = AdvertisementAreaData.getInstance();
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.START);
        stringBuffer.append(advertisementAreaData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(StoreFrontData.getInstance().NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementAreaData.DESCRIPTION).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementAreaData.CONSTRAINTS).append(this.sqlTypeStrings.BLOB_NOT_NULL).append(AdvertisementCampaignData.getInstance().NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(advertisementAreaData.NAME).append(this.sqlStrings.END);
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
        super.updateWhere(AdvertisementAreaData.getInstance().NAME, (cast updatedValues.get(AdvertisementAreaData.getInstance().NAME) : String), updatedValues);
    }

    public override function dropTable() : String {
        return super.dropTable();
    }

    public override function insert_BasicArrayList(values : BasicArrayList) : Void {
        super.insert_BasicArrayList(values);
    }

}

