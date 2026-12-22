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
package org.allbinary.data.tables.staticpages;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.context.modules.storefront.StoreFrontData;
import org.allbinary.business.init.db.StaticPagesDbInitInfo;
import org.allbinary.business.user.commerce.inventory.item.BasicItemData;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlBean;
import org.allbinary.logic.control.search.SearchData;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class StaticPagesEntity extends AbSqlBean implements StaticPagesEntityInterface {
    public final logUtil_StaticPagesEntity : LogUtil;
    public final basicItemData : BasicItemData;
    private final TABLENAME : String = "staticpages";
    public function new() {
        super(new StaticPagesDbInitInfo());
        this.logUtil_StaticPagesEntity = LogUtil.getInstance();
        this.basicItemData = BasicItemData.getInstance();
        this.setTableName(this.TABLENAME);
    }

    public override function insert_BasicArrayList(values : BasicArrayList) : Void {
        try {
            super.insert_BasicArrayList(values);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_StaticPagesEntity.putF(this.commonStrings.SUCCESS, this, INSERT);
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_StaticPagesEntity.put(this.commonStrings.FAILURE, this, INSERT, e);
            }
        }
    }

    public function getFile(store : String, keywords : String) : String {
        var whereHashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        whereHashMap.put(StoreFrontData.getInstance().NAME, store);
        whereHashMap.put(basicItemData.KEYWORDS, keywords);
        var file : String = super.getField(whereHashMap, SearchData.PAGE);
        return file;
    }

    public function delete(keywords : String) : Void {
        super.deleteWhere(basicItemData.KEYWORDS, keywords);
    }

    public override function dropTable() : String {
        var returnStr : String = super.dropTable();
        return returnStr;
    }

    public function update(updatedValues : HashMap<Dynamic, Dynamic>) : Void {
        super.updateWhere(basicItemData.KEYWORDS, (cast updatedValues.get(basicItemData.KEYWORDS) : String), updatedValues);
    }

    public function createTableStatement() : String {
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(TABLENAME).append(this.sqlStrings.START).append(StoreFrontData.getInstance().NAME).append(this.sqlTypeStrings.SIXTY_CHAR_COLUMN_NOT_NULL).append(basicItemData.KEYWORDS).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(SearchData.PAGE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(StoreFrontData.getInstance().NAME).append(CommonSeps.getInstance().COMMA_SEP).append(basicItemData.KEYWORDS).append(this.sqlStrings.END);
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

}

