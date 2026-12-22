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
package org.allbinary.data.tables.workflow;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.DynamicObjectData;
import org.allbinary.business.context.modules.storefront.StoreFrontData;
import org.allbinary.business.entry.EntryData;
import org.allbinary.business.init.db.UserDbInitInfo;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlBean;
import org.allbinary.logic.control.workflow.DbWorkFlowFactory;
import org.allbinary.logic.control.workflow.WorkFlowData;
import org.allbinary.logic.control.workflow.WorkFlowInterface;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.system.security.licensing.LicensingException;
import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class WorkFlowEntity extends AbSqlBean implements WorkFlowEntityInterface {
    public final logUtil_WorkFlowEntity : LogUtil;
    private final abeClientInformation : AbeClientInformationInterface;
    public final tableName_WorkFlowEntity : String = "workflows";
    private final METHOD_GET : String = "get()";
    private final METHOD_UPDATE : String = "update";
    public function new() {
        super(new UserDbInitInfo());
        this.logUtil_WorkFlowEntity = LogUtil.getInstance();
        this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        this.setTableName(this.tableName_WorkFlowEntity);
    }

    public override function insert_BasicArrayList(values : BasicArrayList) : Void {
        try {
            super.insert_BasicArrayList(values);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_WorkFlowEntity.putF(this.commonStrings.SUCCESS, this, INSERT);
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_WorkFlowEntity.put(this.commonStrings.FAILURE, this, INSERT, e);
            }
        }
    }

    public function delete(name : String, storeName : String) : Void {
        try {
            final keysAndValues : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            keysAndValues.put(WorkFlowData.getInstance().NAME, name);
            keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
            super.deleteWhere(keysAndValues);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_WorkFlowEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete);
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_WorkFlowEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e);
            }
        }
    }

    public function get(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            return this.get_String_String(args[0], args[1]);
        }
        if (args.length == 1) {
            return this.get_String(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: get");
    }

    // throws Exception, LicensingException
    public function get_String_String(name : String, storeName : String) : WorkFlowInterface {
        try {
            final keysAndValues : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            keysAndValues.put(WorkFlowData.getInstance().NAME, name);
            keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
            final hashMap : HashMap<Dynamic, Dynamic> = super.getRow(keysAndValues);
            return (cast DbWorkFlowFactory.getInstance().getInstanceFor(this.abeClientInformation, hashMap) : WorkFlowInterface);
        } catch (e : LicensingException) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_WorkFlowEntity.put(this.commonStrings.FAILURE, this, METHOD_GET, e);
            }
            throw e;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_WorkFlowEntity.put(this.commonStrings.FAILURE, this, METHOD_GET, e);
            }
            throw e;
        }
    }

    public function get_String(storeName : String) : BasicArrayList {
        try {
            var workFlowsVector : BasicArrayList = new BasicArrayListD();
            var keysAndValues : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            keysAndValues.put(StoreFrontData.getInstance().NAME, storeName);
            var hashMapVector : BasicArrayList = super.getRows(keysAndValues);
            var size : Int = hashMapVector.size();
            for (i in 0...size) {
                var workFlowHashMap : HashMap<Dynamic, Dynamic> = (cast hashMapVector.get(i) : HashMap<Dynamic, Dynamic>);
                if (workFlowHashMap != null) {
                    workFlowsVector.add(DbWorkFlowFactory.getInstance().getInstanceFor(abeClientInformation, workFlowHashMap));
                }
            }
            return workFlowsVector;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_WorkFlowEntity.put(this.commonStrings.FAILURE, this, this.METHOD_GET, e);
            }
            return null;
        }
    }

    public function update(updatedValues : HashMap<Dynamic, Dynamic>) : Void {
        try {
            var wherekeysAndValues : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            wherekeysAndValues.put(WorkFlowData.getInstance().NAME, (cast updatedValues.get(WorkFlowData.getInstance().NAME) : String));
            wherekeysAndValues.put(StoreFrontData.getInstance().NAME, (cast updatedValues.get(StoreFrontData.getInstance().NAME) : String));
            super.updateWhere(wherekeysAndValues, updatedValues);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_WorkFlowEntity.put(this.commonStrings.FAILURE, this, METHOD_UPDATE, e);
            }
        }
    }

    public function createTableStatement() : String {
        final workFlowData : WorkFlowData = WorkFlowData.getInstance();
        final stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(tableName_WorkFlowEntity).append(this.sqlStrings.START).append(workFlowData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(StoreFrontData.getInstance().NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(DynamicObjectData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(workFlowData.DATA).append(this.sqlTypeStrings.BLOB_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(workFlowData.NAME).append(this.sqlStrings.END);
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

