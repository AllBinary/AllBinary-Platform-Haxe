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
package org.allbinary.data.tables.user.address;

import jre.util.Calendar;
import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.entry.EntryData;
import org.allbinary.business.init.db.UserDbInitInfo;
import org.allbinary.business.user.UserData;
import org.allbinary.business.user.address.StreetAddress;
import org.allbinary.business.user.address.StreetAddressData;
import org.allbinary.data.tables.TableDataFactory;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlBean;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class StreetAddressesEntity extends AbSqlBean implements StreetAddressesEntityInterface {
    public var logUtil_StreetAddressesEntity : LogUtil;
    private var userName : String;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(StreetAddressesEntity);
        if (args.length == 0) {
            super(new UserDbInitInfo());
        this.logUtil_StreetAddressesEntity = LogUtil.getInstance();
            this._newStreetAddressesEntity0();
        }
        else if (args.length == 1) {
            final userName : String = args[0];
            super(new UserDbInitInfo());
        this.logUtil_StreetAddressesEntity = LogUtil.getInstance();
            this._newStreetAddressesEntity1(userName);
        }
    }

    private function _newStreetAddressesEntity0() : Void {
    }

    private function _newStreetAddressesEntity1(userName : String) : Void {
        this.userName = userName;
    }

    public function remove(index : Null<Int>) : Void {
        try {
            var whereHashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            whereHashMap.put(UserData.USERNAME, this.userName);
            whereHashMap.put(StreetAddressData.ID, (cast Std.string(index) : String));
            super.deleteWhere(whereHashMap);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_StreetAddressesEntity.putF(this.commonStrings.SUCCESS, this, "remove");
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_StreetAddressesEntity.put(this.commonStrings.FAILURE, this, "remove", e);
            }
        }
    }

    public function add(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            this.add_StreetAddress(args[0]);
            return null;
        }
        if (args.length == 2) {
            this.add_StreetAddress_String(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: add");
    }

    public function add_StreetAddress(address : StreetAddress) : Void {
        this.add(address, TableDataFactory.getInstance().INTEGER_MAX_VALUE_STRING);
    }

    private function add_StreetAddress_String(address : StreetAddress, index : String) : Void {
        try {
            var values : BasicArrayList = new BasicArrayListD();
            values.add(index);
            values.add(this.userName);
            values.add(StringUtil.getInstance().EMPTY_STRING);
            values.add(address.getName());
            values.add(address.getStreet());
            values.add(address.getCity());
            values.add(address.getState());
            values.add(address.getCode());
            values.add(address.getCountry());
            var calendar : Calendar = Calendar.getInstance();
            var time : String = jre.lang.JavaString.fromAny(Std.string(calendar.getTimeInMillis()));
            values.add(time);
            super.insert(values);
            this.setDefault(getLastId());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_StreetAddressesEntity.putF(this.commonStrings.SUCCESS, this, "add");
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_StreetAddressesEntity.put(this.commonStrings.FAILURE, this, "add", e);
            }
        }
    }

    public function update(address : StreetAddress) : Void {
        try {
            var addressHashMap : HashMap<Dynamic, Dynamic> = address.toHashMap();
            var whereKeyValuePairs : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            whereKeyValuePairs.put(StreetAddressData.ID, address.getId());
            whereKeyValuePairs.put(UserData.USERNAME, this.userName);
            super.updateWhere(whereKeyValuePairs, addressHashMap);
            this.setDefault(address.getId());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_StreetAddressesEntity.putF(this.commonStrings.SUCCESS, this, "update");
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_StreetAddressesEntity.put(this.commonStrings.FAILURE, this, "add", e);
            }
        }
    }

    public function getLastId() : String {
        return super.getLargestIntegerInColumnWhere(StreetAddressData.ID, UserData.USERNAME, userName);
    }

    public function get(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.get_();
        }
        if (args.length == 1) {
            return this.get_Integer(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: get");
    }

    public function get_() : BasicArrayList {
        try {
            var streetAddressVector : BasicArrayList = new BasicArrayListD();
            var keyAndValue : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            keyAndValue.put(UserData.USERNAME, this.userName);
            var addressList : BasicArrayList = super.getRows(keyAndValue);
            final size : Int = addressList.size();
            for (index in 0...size) {
                var addressHashMap : HashMap<Dynamic, Dynamic> = (cast addressList.get(index) : HashMap<Dynamic, Dynamic>);
                var streetAddress : StreetAddress = new StreetAddress(addressHashMap);
                if (streetAddress != null) {
                    streetAddressVector.add(streetAddress);
                }
            }
            return streetAddressVector;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_StreetAddressesEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
    }

    public function get_Integer(index : Null<Int>) : StreetAddress {
        try {
            var keyAndValue : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            keyAndValue.put(UserData.USERNAME, this.userName);
            keyAndValue.put(StreetAddressData.ID, Std.string(index));
            var addressHashMap : HashMap<Dynamic, Dynamic> = super.getRow(keyAndValue);
            if (addressHashMap != null) {
                return new StreetAddress(addressHashMap);
            } else {
                return null;
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_StreetAddressesEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
    }

    public function getDefault() : StreetAddress {
        try {
            var addressHashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            var updateKeyAndValue : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            updateKeyAndValue.put(StreetAddressData.DEFAULT, StreetAddressData.DEFAULT);
            updateKeyAndValue.put(UserData.USERNAME, this.userName);
            addressHashMap = super.getRow(updateKeyAndValue);
            if (addressHashMap != null) {
                var streetAddress : StreetAddress = new StreetAddress(addressHashMap);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                    this.logUtil_StreetAddressesEntity.putF(this.commonStrings.SUCCESS, this, "getDefault");
                }
                return streetAddress;
            } else {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                    this.logUtil_StreetAddressesEntity.putF("No Default Address Found", this, "getDefault");
                }
                return null;
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_StreetAddressesEntity.put(this.commonStrings.FAILURE, this, "getDefault", e);
            }
            return null;
        }
    }

    public function setDefault(value : String) : Void {
        try {
            var updateKeyAndValue : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            var whereKeyAndValue : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            whereKeyAndValue.put(UserData.USERNAME, this.userName);
            var streetAddress : StreetAddress = this.getDefault();
            if (streetAddress != null) {
                updateKeyAndValue.put(StreetAddressData.DEFAULT, StringUtil.getInstance().EMPTY_STRING);
                whereKeyAndValue.put(StreetAddressData.ID, streetAddress.getId());
                super.updateWhere(whereKeyAndValue, updateKeyAndValue);
            }
            whereKeyAndValue.put(StreetAddressData.ID, value);
            updateKeyAndValue.put(StreetAddressData.DEFAULT, StreetAddressData.DEFAULT);
            super.updateWhere(whereKeyAndValue, updateKeyAndValue);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_StreetAddressesEntity.putF(this.commonStrings.SUCCESS, this, "setDefault");
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_StreetAddressesEntity.put(this.commonStrings.FAILURE, this, "setShippingAddress", e);
            }
        }
    }

    public function getUserName() : String {
        return this.userName;
    }

    public function createTableStatement() : String {
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.getTableName()).append(this.sqlStrings.START).append(StreetAddressData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append(UserData.USERNAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(StreetAddressData.DEFAULT).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(StreetAddressData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(StreetAddressData.STREET).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(StreetAddressData.CITY).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(StreetAddressData.STATE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(StreetAddressData.CODE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(StreetAddressData.COUNTRY).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(StreetAddressData.ID).append(this.sqlStrings.END);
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

    public function drop() : String {
        return super.dropTable();
    }

    public override function dropTable() : String {
        return super.dropTable();
    }

}

