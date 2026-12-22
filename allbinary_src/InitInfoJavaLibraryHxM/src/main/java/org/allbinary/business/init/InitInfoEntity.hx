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
package org.allbinary.business.init;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.init.db.UserDbInitInfo;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.PreLogUtil;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;
import org.allbinary.logic.io.path.AbPathData;
import org.allbinary.logic.string.StringMaker;

class InitInfoEntity extends InitSql {
    private final NAME : String = "InitInfoEntity";
    private final NOTHING : String = "NOTHING";
    private final tableName_InitInfoEntity : String = "initdata";
    private final tableData : String;
    private final NOT_IN_DB : String = "Not In DB";
    private final METHOD_GET : String = "get()";
    private final METHOD_IS : String = "is()";
    private final METHOD_ADD : String = "add()";
    private final CREATED_SUCCESS : String = " Created Successfully";
    private final FAILED_TO_CREATE : String = "Failed to create ";
    public function new() {
        super(new UserDbInitInfo());
        final stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append(this.tableName_InitInfoEntity);
        stringBuffer.append(this.sqlStrings.START);
        stringBuffer.append(this.NOTHING);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(InitInfo.getInstance().TESTING);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(InitInfo.getInstance().TESTHTMLPATH);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(InitInfo.getInstance().MAINPATH);
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append(this.NOTHING);
        stringBuffer.append(this.sqlStrings.END);
        this.tableData = Std.string(stringBuffer);
        this.setTable(this.tableName_InitInfoEntity);
    }

    public function get() : Bool {
        try {
            var keyAndValue : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            keyAndValue.put(this.NOTHING, this.NOTHING);
            var hashMap : HashMap<Dynamic, Dynamic> = getRow(keyAndValue);
            if (hashMap != null) {
                InitInfo.getInstance().set(hashMap);
                return true;
            } else {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER)) {
                    PreLogUtil.put(this.NOT_IN_DB, NAME, this.METHOD_GET);
                }
                return false;
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)) {
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.NAME, this.METHOD_GET, e);
            }
            return false;
        }
    }

    public function is() : Bool {
        try {
            var keyAndValue : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            keyAndValue.put(this.NOTHING, this.NOTHING);
            var hashMap : HashMap<Dynamic, Dynamic> = getRow(keyAndValue);
            if (hashMap != null) {
                return true;
            } else {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER)) {
                    PreLogUtil.put(this.NOT_IN_DB, this.NAME, this.METHOD_IS);
                }
                return false;
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)) {
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.NAME, this.METHOD_IS, e);
            }
            return false;
        }
    }

    public function update() : Void {
        updateWhere(NOTHING, NOTHING, InitInfo.getInstance().toHashMap());
    }

    public function add() : Void {
        try {
            var values : BasicArrayList = new BasicArrayListD();
            values.add(this.NOTHING);
            values.add(InitInfo.getInstance().getTesting());
            values.add(InitInfo.getInstance().getTestHtmlPath());
            values.add(InitInfo.getInstance().getMainPath());
            insert(values);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)) {
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.NAME, this.METHOD_ADD, e);
            }
        }
    }

    public override function createTable(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.createTable_();
        }
        return super.createTable(...args);
    }

    public function createTable_() : String {
        if (super.createTable(this.tableData)) {
            return this.tableName_InitInfoEntity + this.CREATED_SUCCESS;
        } else {
            var stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append(this.FAILED_TO_CREATE);
            stringBuffer.append(this.tableData);
            stringBuffer.append(AbPathData.getInstance().EXTENSION_SEP);
            return Std.string(stringBuffer);
        }
    }

}

