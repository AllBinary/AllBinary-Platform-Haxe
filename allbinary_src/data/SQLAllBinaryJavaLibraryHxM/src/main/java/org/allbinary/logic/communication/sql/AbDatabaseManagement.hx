/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
package org.allbinary.logic.communication.sql;

import jre.net.InetAddress;
import org.allbinary.business.init.db.DatabaseConnectionInfoInterface;
import org.allbinary.business.init.db.DbConnectionInfo;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonStrings;

class AbDatabaseManagement extends AbSqlBean {
    public var logUtil_AbDatabaseManagement : LogUtil;
    public var commonStrings_AbDatabaseManagement : CommonStrings;
    public var sqlCommandLog : StringMaker;
    private var GRANT_ALL : String = "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ";
    private var DOT_STAR : String = ".*";
    private var TO : String = " TO ";
    private var AT_LOCALHOST : String = "@localhost";
    private var IDENTIFIED_BY : String = " IDENTIFIED BY '";
    private var WITH_GRANT_OPTION : String = "' WITH GRANT OPTION";
    private var FAILED : String = "Failed";
    private var GET_HOST_NAME : String = "getHostName()";
    private var METHOD_ADD_USER : String = "addUser()";
    public var METHOD_ADD_USERS : String = "addUsers()";
    private var METHOD_ADD_DB : String = "addDb()";
    public var METHOD_ADD_DATABASES : String = "addDatabases()";
    public var METHOD_ADD_TABLES : String = "addTables()";
    public var UNABLE_TO_CREATE_USER : String = "Unable to Create User: ";
    public var UNABLE_TO_CREATE_DATABASE : String = "Unable to Create Database: ";
    public var UNABLE_TO_CREATE_TABLES : String = "Unable to Create Tables";
    public var ADD_TABLES_RESULTS_LABEL : String = "Add Table Results: ";
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(AbDatabaseManagement);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "DatabaseConnectionInfoInterface" : (args[0] == null || Std.isOfType(args[0], DatabaseConnectionInfoInterface))) && !((jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "DbConnectionInfo" : (args[0] == null || Std.isOfType(args[0], DbConnectionInfo))))) {
            final databaseConnectionInfoInterface : DatabaseConnectionInfoInterface = args[0];
            super((cast databaseConnectionInfoInterface : DbConnectionInfo));
        this.logUtil_AbDatabaseManagement = LogUtil.getInstance();
        this.commonStrings_AbDatabaseManagement = CommonStrings.getInstance();
        this.sqlCommandLog = new StringMaker();
            this._newAbDatabaseManagement0(databaseConnectionInfoInterface);
        }
        else if (args.length == 1) {
            final connectionInfo : DbConnectionInfo = args[0];
            super(connectionInfo);
        this.logUtil_AbDatabaseManagement = LogUtil.getInstance();
        this.commonStrings_AbDatabaseManagement = CommonStrings.getInstance();
        this.sqlCommandLog = new StringMaker();
            this._newAbDatabaseManagement1(connectionInfo);
        }
    }

    private function _newAbDatabaseManagement0(databaseConnectionInfoInterface : DatabaseConnectionInfoInterface) : Void {
    }

    private function _newAbDatabaseManagement1(connectionInfo : DbConnectionInfo) : Void {
    }

    private function getHostName() : String {
        try {
            var addr : InetAddress = InetAddress.getLocalHost();
            return addr.getHostName();
        } catch (e : haxe.Exception) {
            this.logUtil_AbDatabaseManagement.put(this.FAILED, this, GET_HOST_NAME, e);
            return null;
        }
    }

    public function addDbUser(...args : Dynamic) : Dynamic {
        if (args.length == 4) {
            return this.addDbUser_String_String_String_String(args[0], args[1], args[2], args[3]);
        }
        if (args.length == 3) {
            return this.addDbUser_String_String_String(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: addDbUser");
    }

    // throws Exception
    public function addDbUser_String_String_String_String(hostName : String, db : String, userName : String, password : String) : Bool {
        final stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.GRANT_ALL);
        stringBuffer.append(db);
        stringBuffer.append(this.DOT_STAR);
        stringBuffer.append(this.TO);
        stringBuffer.append(userName);
        stringBuffer.append(hostName);
        stringBuffer.append(this.IDENTIFIED_BY);
        stringBuffer.append(password);
        stringBuffer.append(this.WITH_GRANT_OPTION);
        var sqlStatement : String = Std.string(stringBuffer);
        this.sqlCommandLog.append(sqlStatement);
        this.sqlCommandLog.append(this.commonSeps.NEW_LINE);
        super.executeSQLStatement(sqlStatement);
        return true;
    }

    public function addDbUser_String_String_String(db : String, userName : String, password : String) : Bool {
        try {
            this.addDbUser_String_String_String_String(this.AT_LOCALHOST, db, userName, password);
            var hostName : String = this.getHostName();
            if (hostName != null) {
                this.addDbUser_String_String_String_String(hostName, db, userName, password);
            }
            return true;
        } catch (e : haxe.Exception) {
            this.logUtil_AbDatabaseManagement.put(this.UNABLE_TO_CREATE_USER + userName, this, this.METHOD_ADD_USER, e);
            return false;
        }
    }

    public function addDb(db : String) : Null<Bool> {
        try {
            var sqlStatement : String = jre.lang.JavaField.text(this.sqlStrings.CREATE_DATABASE) + db;
            this.sqlCommandLog.append(sqlStatement);
            this.sqlCommandLog.append(this.commonSeps.NEW_LINE);
            super.executeSQLStatement(sqlStatement);
            return true;
        } catch (e : haxe.Exception) {
            this.logUtil_AbDatabaseManagement.put(this.UNABLE_TO_CREATE_DATABASE + db, this, this.METHOD_ADD_DB, e);
            return false;
        }
    }

}

