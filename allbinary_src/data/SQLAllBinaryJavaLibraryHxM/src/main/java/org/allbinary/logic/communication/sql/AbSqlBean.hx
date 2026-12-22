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

//import java.sql.ResultSet;
import jre.util.HashMap;
import jre.util.Set;
import org.allbinary.business.init.db.DbConnectionInfo;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.globals.GLOBALS2;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class AbSqlBean extends AbSqlRow {
    public final logUtil_AbSqlBean : LogUtil;
    private final METHOD_GET_FIELD : String = "getField";
    private final METHOD_IS_SUBSET_OF_ENTRY : String = "isSubsetOfEntry";
    public function new(databaseConnectionInfoInterface : DbConnectionInfo) {
        super(databaseConnectionInfoInterface);
        this.logUtil_AbSqlBean = LogUtil.getInstance();
    }

    public function getField(...args : Dynamic) : Dynamic {
        if (args.length == 3) {
            return this.getField_String_String_String(args[0], args[1], args[2]);
        }
        if (args.length == 2) {
            return this.getField_HashMap_String(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getField");
    }

    public function getField_String_String_String(key : String, value : String, requestedField : String) : String {
        final stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.sqlStrings.SELECT);
        stringBuffer.append(requestedField);
        stringBuffer.append(this.sqlStrings.FROM);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.WHERE);
        stringBuffer.append(key);
        stringBuffer.append(this.sqlStrings.EQUAL_QUOTE);
        stringBuffer.append(value);
        stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
        final sqlStatement : String = Std.string(stringBuffer);
        try {
            var field : String = this.stringUtil.EMPTY_STRING;
            final rset : ResultSet = executeSQLStatement(sqlStatement);
            while (rset.next()) {
                field = rset.getString(requestedField);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                    stringBuffer.delete(0, stringBuffer.length());
                    stringBuffer.append(this.sqlStrings.SQL_STATEMENT_LABEL);
                    stringBuffer.append(sqlStatement);
                    stringBuffer.append(this.sqlStrings.FIELD_VALUE);
                    stringBuffer.append(field);
                    this.logUtil_AbSqlBean.putF(Std.string(stringBuffer), this, this.METHOD_GET_FIELD);
                }
                return field;
            }
            return null;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)) {
                this.logUtil_AbSqlBean.put(this.FAILED_SQL_STATEMENT + sqlStatement, this, METHOD_GET_FIELD, e);
            }
            return this.FAILED_SQL_STATEMENT + sqlStatement;
        }
    }

    public function getField_HashMap_String(keysAndValues : HashMap<Dynamic, Dynamic>, requestedField : String) : String {
        final stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.sqlStrings.SELECT);
        stringBuffer.append(requestedField);
        stringBuffer.append(this.sqlStrings.FROM);
        stringBuffer.append(this.getTableName());
        stringBuffer.append(this.sqlStrings.WHERE);
        try {
            var field : String = this.stringUtil.EMPTY_STRING;
            final set : Set<Dynamic> = keysAndValues.keySet();
            final keyArray : haxe.ds.Vector<Any> = set.toArray();
            final size : Int = keyArray.length;
            var key : String = null;
            var value : String = null;
            for (i in 0...size) {
                key = (cast keyArray[i] : String);
                value = (cast keysAndValues.get(key) : String);
                stringBuffer.append(key);
                stringBuffer.append(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append(value);
                stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
                if (i < size - 1) {
                    stringBuffer.append(this.sqlStrings.AND);
                }
            }
            final sqlStatement : String = Std.string(stringBuffer);
            final rset : ResultSet = executeSQLStatement(sqlStatement);
            while (rset.next()) {
                field = rset.getString(requestedField);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                    stringBuffer.delete(0, stringBuffer.length());
                    stringBuffer.append(this.sqlStrings.SQL_STATEMENT_LABEL);
                    stringBuffer.append(sqlStatement);
                    stringBuffer.append(this.sqlStrings.FIELD_VALUE);
                    stringBuffer.append(field);
                    this.logUtil_AbSqlBean.putF(Std.string(stringBuffer), this, this.METHOD_GET_FIELD);
                }
                return field;
            }
            return null;
        } catch (e : haxe.Exception) {
            final sqlStatement : String = Std.string(stringBuffer);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)) {
                this.logUtil_AbSqlBean.put(this.FAILED_SQL_STATEMENT + sqlStatement, this, METHOD_GET_FIELD, e);
            }
            return this.FAILED_SQL_STATEMENT + sqlStatement;
        }
    }

    public function isSubsetOfEntry(key : String, value : String, columnsAndValues : HashMap<Dynamic, Dynamic>) : String {
        final stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.sqlStrings.SELECT);
        try {
            final keyArray : haxe.ds.Vector<Any> = columnsAndValues.keySet().toArray();
            final size : Int = keyArray.length;
            stringBuffer.append(this.commonSeps.SPACE);
            stringBuffer.append(key);
            for (i in 0...size) {
                stringBuffer.append(this.commonSeps.SPACE);
                stringBuffer.append(Std.string(keyArray[i]));
            }
            stringBuffer.append(this.sqlStrings.FROM);
            stringBuffer.append(this.getTableName());
            stringBuffer.append(this.sqlStrings.WHERE);
            stringBuffer.append(key);
            stringBuffer.append(this.sqlStrings.EQUAL_QUOTE);
            stringBuffer.append(value);
            stringBuffer.append(this.sqlStrings.CLOSE_QUOTE);
            final sqlStatement : String = Std.string(stringBuffer);
            final rset : ResultSet = executeSQLStatement(sqlStatement);
            var columnName : String = null;
            var field : String = null;
            while (rset.next()) {
                var keyArray2 : haxe.ds.Vector<Any> = columnsAndValues.keySet().toArray();
                var size2 : Int = keyArray2.length;
                for (i in 0...size2) {
                    columnName = Std.string(keyArray2[i]);
                    field = Std.string(rset.getObject(columnName));
                    if (Reflect.compare(field, (cast columnsAndValues.get(columnName) : String)) != 0) {
                        return GLOBALS2.NOTASUBSET;
                    }
                }
            }
            if (rset.getRow() != 1) {
                return GLOBALS2.NOTASUBSET;
            } else {
                return GLOBALS2.ISASUBSET;
            }
        } catch (e : haxe.Exception) {
            final sqlStatement : String = Std.string(stringBuffer);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)) {
                this.logUtil_AbSqlBean.put(this.FAILED_SQL_STATEMENT + sqlStatement, this, METHOD_IS_SUBSET_OF_ENTRY, e);
            }
            return this.FAILED_SQL_STATEMENT + sqlStatement;
        }
    }

}

