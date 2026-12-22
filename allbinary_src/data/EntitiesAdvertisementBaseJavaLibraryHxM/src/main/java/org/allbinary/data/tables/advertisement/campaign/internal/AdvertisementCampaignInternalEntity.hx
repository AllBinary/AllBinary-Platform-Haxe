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
package org.allbinary.data.tables.advertisement.campaign.internal;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.advertisement.campaign.AdvertisementCampaign;
import org.allbinary.business.advertisement.campaign.AdvertisementCampaignData;
import org.allbinary.business.advertisement.campaign.AdvertisementCampaignInterface;
import org.allbinary.business.advertisement.campaign.AdvertisementCampaigns;
import org.allbinary.business.advertisement.campaign.AdvertisementCampaignsInterface;
import org.allbinary.business.context.modules.storefront.StoreFrontData;
import org.allbinary.business.entry.EntryData;
import org.allbinary.business.init.db.UserDbInitInfo;
import org.allbinary.business.time.TimeData;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlBean;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class AdvertisementCampaignInternalEntity extends AbSqlBean implements AdvertisementCampaignInternalEntityInterface {
    public final logUtil_AdvertisementCampaignInternalEntity : LogUtil;
    public final tableName_AdvertisementCampaignInternalEntity : String = "adCampaignInternal";
    public function new() {
        super(new UserDbInitInfo());
        this.logUtil_AdvertisementCampaignInternalEntity = LogUtil.getInstance();
        this.setTableName(this.tableName_AdvertisementCampaignInternalEntity);
    }

    public function delete(value : String) : Void {
        try {
            super.deleteWhere(StoreFrontData.getInstance().NAME, value);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_AdvertisementCampaignInternalEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete);
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_AdvertisementCampaignInternalEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e);
            }
        }
    }

    public function getCampaignsInStore(storeName : String) : AdvertisementCampaignsInterface {
        var keysAndValues : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
        var hashMapVector : BasicArrayList = super.getRows(keysAndValues);
        var vector : BasicArrayList = new BasicArrayListD();
        final size : Int = hashMapVector.size();
        for (index in 0...size) {
            var hashMap : HashMap<Dynamic, Dynamic> = (cast hashMapVector.get(index) : HashMap<Dynamic, Dynamic>);
            if (hashMap != null) {
                vector.add((cast new AdvertisementCampaign(hashMap) : AdvertisementCampaignInterface));
            }
        }
        return (cast new AdvertisementCampaigns(vector) : AdvertisementCampaignsInterface);
    }

    public function get(storeName : String, name : String) : AdvertisementCampaignInterface {
        var keysAndValues : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
        keysAndValues.put(AdvertisementCampaignData.getInstance().NAME, name);
        var hashMap : HashMap<Dynamic, Dynamic> = super.getRow(keysAndValues);
        if (hashMap != null) {
            return (cast new AdvertisementCampaign(hashMap) : AdvertisementCampaignInterface);
        } else {
            return null;
        }
    }

    public function update(updatedValues : HashMap<Dynamic, Dynamic>) : Void {
        super.updateWhere(EntryData.getInstance().getInstanceFor().ID, (cast updatedValues.get(EntryData.getInstance().getInstanceFor().ID) : String), updatedValues);
    }

    public function createTableStatement() : String {
        var entryData : EntryData = EntryData.getInstance().getInstanceFor();
        var advertisementCampaignData : AdvertisementCampaignData = AdvertisementCampaignData.getInstance();
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.START);
        stringBuffer.append(entryData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(StoreFrontData.getInstance().NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementCampaignData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementCampaignData.DESCRIPTION).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementCampaignData.CONFIG).append(this.sqlTypeStrings.BLOB_NOT_NULL).append(TimeData.getInstance().START).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(TimeData.getInstance().END).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(entryData.TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(entryData.LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(entryData.ID).append(this.sqlStrings.END);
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

    public override function dropTable() : String {
        return super.dropTable();
    }

    public override function insert_BasicArrayList(values : BasicArrayList) : Void {
        super.insert_BasicArrayList(values);
    }

}

