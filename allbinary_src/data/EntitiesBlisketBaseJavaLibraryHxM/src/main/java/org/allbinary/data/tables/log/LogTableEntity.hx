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
package org.allbinary.data.tables.log;

import org.allbinary.business.entry.EntryData;
import org.allbinary.business.init.db.LogDbInitInfo;
import org.allbinary.logic.communication.http.request.AbeHttpRequestInfoData;
import org.allbinary.logic.communication.sql.AbSqlBean;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;

class LogTableEntity extends AbSqlBean implements LogTableEntityInterface {
    private final tableName_LogTableEntity : String = "log";
    public function new() {
        super(new LogDbInitInfo());
        this.setTableName(this.tableName_LogTableEntity);
    }

    public function createTableStatement() : String {
        final abeHttpRequestInfoData : AbeHttpRequestInfoData = AbeHttpRequestInfoData.getInstance();
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(tableName_LogTableEntity).append(this.sqlStrings.START).append(this.sqlStrings.ID).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(abeHttpRequestInfoData.HTTP_USER_AGENT).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(abeHttpRequestInfoData.REMOTE_HOST).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(abeHttpRequestInfoData.REMOTE_ADDRESS).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(abeHttpRequestInfoData.REQUEST_FILE_PATH).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(abeHttpRequestInfoData.REMOTE_PORT).append(this.sqlTypeStrings.MAX_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(this.sqlStrings.ID).append(this.sqlStrings.END);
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

    public override function deleteWhere_String_String(key : String, value : String) : Void {
        super.deleteWhere_String_String(key, value);
    }

    public override function insert_BasicArrayList(values : BasicArrayList) : Void {
        super.insert_BasicArrayList(values);
    }

    public override function dropTable() : String {
        return super.dropTable();
    }

}

