/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
package org.allbinary.data.tables.generator;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.init.db.UserDbInitInfo;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlBean;
import org.allbinary.logic.string.StringMaker;

class IdGeneratorEntity extends AbSqlBean implements IdGeneratorEntityInterface {
    public final logUtil_IdGeneratorEntity : LogUtil;
    private final tableName_IdGeneratorEntity : String = "idgenerator";
    private final tableData : String;
    public final NAME : String = "NAME";
    public final VALUE : String = "VALUE";
    public function new() {
        super(new UserDbInitInfo());
        this.logUtil_IdGeneratorEntity = LogUtil.getInstance();
        this.tableData = Std.string(new StringMaker().append(this.sqlStrings.CREATE_TABLE).append(tableName_IdGeneratorEntity).append(this.sqlStrings.START).append(NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(VALUE).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(NAME).append(this.sqlStrings.END));
        super.setTableName(this.tableName_IdGeneratorEntity);
    }

    // throws Exception
    public function get(name : String) : Null<haxe.Int64> {
        var keysAndValues : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        keysAndValues.put(this.NAME, name);
        var hashMap : HashMap<Dynamic, Dynamic> = super.getRow(keysAndValues);
        if (Reflect.compare(((cast hashMap.get(this.NAME) : String)), name) != 0) {
            throw new jre.lang.JavaException("results do not match");
        }
        var value : String = (cast hashMap.get(this.VALUE) : String);
        return haxe.Int64.parseString(value);
    }

    public override function insert_BasicArrayList(values : BasicArrayList) : Void {
        try {
            super.insert_BasicArrayList(values);
            this.logUtil_IdGeneratorEntity.putF(this.commonStrings.SUCCESS, this, INSERT);
        } catch (e : haxe.Exception) {
            this.logUtil_IdGeneratorEntity.put(this.commonStrings.FAILURE, this, INSERT, e);
        }
    }

    public function delete(value : String) : Void {
        try {
            super.deleteWhere_String_String(this.NAME, value);
            this.logUtil_IdGeneratorEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete);
        } catch (e : haxe.Exception) {
            this.logUtil_IdGeneratorEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e);
        }
    }

    public function update(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            this.update_String_Long(args[0], args[1]);
            return null;
        }
        if (args.length == 1) {
            this.update_HashMap(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: update");
    }

    public function update_String_Long(name : String, value : Null<haxe.Int64>) : Void {
        final map : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        map.put(this.NAME, name);
        map.put(this.VALUE, Std.string(value));
        this.update(map);
    }

    public function update_HashMap(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        super.updateWhere(this.NAME, (cast hashMap.get(this.NAME) : String), hashMap);
    }

    public override function createTable(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.createTable_();
        }
        return super.createTable(...args);
    }

    public function createTable_() : String {
        var returnStr : String = super.createTable(tableData);
        return returnStr;
    }

    public override function dropTable() : String {
        return super.dropTable();
    }

    public override function deleteWhere_String_String(key : String, value : String) : Void {
        super.deleteWhere_String_String(key, value);
    }

}

