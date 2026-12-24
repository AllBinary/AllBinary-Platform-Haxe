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
package org.allbinary.logic.communication.sql;

import org.allbinary.business.init.db.DbConnectionInfo;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class AbSqlTable extends AbSqlBasic {
    public final logUtil_AbSqlTable : LogUtil;
    private var tableName : String = null;
    private final METHOD_CREATED_TABLE : String = "createTable()";
    private final METHOD_DROP_TABLE : String = "dropTable()";
    private final TABLE_CREATION_SUCCESS : String = "Table Creation Successful: ";
    private final DROPPED_SUCCESS : String = " Dropped Successfully";
    public function new(databaseConnectionInfoInterface : DbConnectionInfo) {
        super(databaseConnectionInfoInterface);
        this.logUtil_AbSqlTable = LogUtil.getInstance();
    }

    public function setTableName(tableName : String) : Void {
        this.tableName = tableName;
    }

    public function getTableName() : String {
        return this.tableName;
    }

    public function createTable(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.createTable_String(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: createTable");
    }

    // synchronized
    public function createTable_String(data : String) : String {
        try {
            this.executeSQLStatement(data);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_AbSqlTable.putF(this.TABLE_CREATION_SUCCESS + this.tableName + " with statement: " + data, this, this.METHOD_CREATED_TABLE);
            }
            return this.tableName + jre.lang.JavaField.text(this.sqlStrings.CREATE_RETURN);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)) {
                this.logUtil_AbSqlTable.put("Table Creation Failed: " + this.tableName + " with statement: " + data, this, this.METHOD_CREATED_TABLE, e);
            }
            return "Failed to Create " + this.tableName + " table.";
        }
    }

    // synchronized
    public function dropTable() : String {
        var sqlStatement : String = jre.lang.JavaField.text(this.sqlStrings.DROP_TABLE) + this.tableName;
        try {
            this.executeSQLStatement(sqlStatement);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_AbSqlTable.putF(this.SUCCESS_SQL_STATEMENT + sqlStatement, this, this.METHOD_DROP_TABLE);
            }
            return tableName + this.DROPPED_SUCCESS;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)) {
                this.logUtil_AbSqlTable.put(this.FAILED_SQL_STATEMENT + sqlStatement, this, this.METHOD_DROP_TABLE, e);
            }
            return "Failed to Drop " + tableName + " table.";
        }
    }

}

