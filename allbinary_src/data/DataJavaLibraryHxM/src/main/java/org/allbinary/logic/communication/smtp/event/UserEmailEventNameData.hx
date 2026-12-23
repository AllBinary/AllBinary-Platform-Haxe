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
package org.allbinary.logic.communication.smtp.event;

import jre.util.HashMap;
import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData;
import org.allbinary.logic.StdUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class UserEmailEventNameData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_userNameEvenNameHashMap = StdUtil.getInstance().createHashMap();
            jvalue_INSTALLER = new UserEmailEventNameData("Installer");
            jvalue_EXCEPTION = new UserEmailEventNameData("Exception");
            jvalue_LOGGEDEXCEPTION = new UserEmailEventNameData("Logged Exception");
            jvalue_ERROR = new UserEmailEventNameData("Error");
            jvalue_OUTOFMEMORY = new UserEmailEventNameData("Out Of Memory Error");
            jvalue_ADMINGENERATINGSTATICPAGES = new UserEmailEventNameData("Admin Generating Static Pages");
            jvalue_STOREERROROCCURRED = new UserEmailEventNameData("Store Error Occurred");
            jvalue_STOREOUTOFMEMORY = new UserEmailEventNameData("Store Out Of Memory Error");
            jvalue_STORECREATED = new UserEmailEventNameData("Store Created");
            jvalue_STOREOPENED = new UserEmailEventNameData("Store Opened");
            jvalue_STORECLOSED = new UserEmailEventNameData("Store Closed");
            jvalue_STOREGENERATINGSTATICPAGES = new UserEmailEventNameData("Store Generating Static Pages");
            jvalue_PRODUCTISOUT = new UserEmailEventNameData("Product Is Out");
            jvalue_PRODUCTISAVAILABLE = new UserEmailEventNameData("Product Is Available");
            jvalue_PRODUCTISOLD = new UserEmailEventNameData("Product Is Old");
            jvalue_PRODUCTISONSALE = new UserEmailEventNameData("Product Is On Sale");
            jvalue_PRODUCTSALEISOVER = new UserEmailEventNameData("Product Sale Is Over");
            jvalue_ORDERPREPROCESSING = new UserEmailEventNameData(OrderHistoryData.PREPROCESSING);
            jvalue_ORDERPROCESSING = new UserEmailEventNameData(OrderHistoryData.PROCESSING);
            jvalue_ORDERCANCELLED = new UserEmailEventNameData(OrderHistoryData.CANCELLED);
            jvalue_ORDERPARTIALLYSHIPPED = new UserEmailEventNameData(OrderHistoryData.PARTIALLYSHIPPED);
            jvalue_ORDERSHIPPED = new UserEmailEventNameData(OrderHistoryData.SHIPPED);
            jvalue_QUOTEREQUEST = new UserEmailEventNameData("Quote Request");
            jvalue_NEWPASSWORD = new UserEmailEventNameData("New Password");
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_userNameEvenNameHashMap : HashMap<Dynamic, Dynamic>;
    private static function get_userNameEvenNameHashMap() : HashMap<Dynamic, Dynamic> { ensureJavaStaticFields(); return jvalue_userNameEvenNameHashMap; }
    private static function set_userNameEvenNameHashMap(v : HashMap<Dynamic, Dynamic>) : HashMap<Dynamic, Dynamic> { ensureJavaStaticFields(); return jvalue_userNameEvenNameHashMap = v; }
    private static var userNameEvenNameHashMap(get, set) : HashMap<Dynamic, Dynamic>
    #else
    private static var userNameEvenNameHashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap()
    #end
    ;
    private static var nextId : Int = 0;
    private var eventNameId : Int = 0;
    private var eventHandlerName : String;
    public function new(eventHandlerName : String) {
        this.eventHandlerName = eventHandlerName;
        this.initNextId();
        UserEmailEventNameData.userNameEvenNameHashMap.put(this.eventHandlerName, this);
    }

    // synchronized
    private function initNextId() : Void {
        this.eventNameId = UserEmailEventNameData.nextId;
        jre.lang.JavaField.op(UserEmailEventNameData.nextId++);
    }

    #if cpp
    private static var jvalue_INSTALLER : UserEmailEventNameData;
    private static function get_INSTALLER() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_INSTALLER; }
    public static var INSTALLER(get, never) : UserEmailEventNameData
    #else
    public static final INSTALLER : UserEmailEventNameData = new UserEmailEventNameData("Installer")
    #end
    ;
    #if cpp
    private static var jvalue_EXCEPTION : UserEmailEventNameData;
    private static function get_EXCEPTION() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_EXCEPTION; }
    public static var EXCEPTION(get, never) : UserEmailEventNameData
    #else
    public static final EXCEPTION : UserEmailEventNameData = new UserEmailEventNameData("Exception")
    #end
    ;
    #if cpp
    private static var jvalue_LOGGEDEXCEPTION : UserEmailEventNameData;
    private static function get_LOGGEDEXCEPTION() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_LOGGEDEXCEPTION; }
    public static var LOGGEDEXCEPTION(get, never) : UserEmailEventNameData
    #else
    public static final LOGGEDEXCEPTION : UserEmailEventNameData = new UserEmailEventNameData("Logged Exception")
    #end
    ;
    #if cpp
    private static var jvalue_ERROR : UserEmailEventNameData;
    private static function get_ERROR() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_ERROR; }
    public static var ERROR(get, never) : UserEmailEventNameData
    #else
    public static final ERROR : UserEmailEventNameData = new UserEmailEventNameData("Error")
    #end
    ;
    #if cpp
    private static var jvalue_OUTOFMEMORY : UserEmailEventNameData;
    private static function get_OUTOFMEMORY() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_OUTOFMEMORY; }
    public static var OUTOFMEMORY(get, never) : UserEmailEventNameData
    #else
    public static final OUTOFMEMORY : UserEmailEventNameData = new UserEmailEventNameData("Out Of Memory Error")
    #end
    ;
    #if cpp
    private static var jvalue_ADMINGENERATINGSTATICPAGES : UserEmailEventNameData;
    private static function get_ADMINGENERATINGSTATICPAGES() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_ADMINGENERATINGSTATICPAGES; }
    public static var ADMINGENERATINGSTATICPAGES(get, never) : UserEmailEventNameData
    #else
    public static final ADMINGENERATINGSTATICPAGES : UserEmailEventNameData = new UserEmailEventNameData("Admin Generating Static Pages")
    #end
    ;
    #if cpp
    private static var jvalue_STOREERROROCCURRED : UserEmailEventNameData;
    private static function get_STOREERROROCCURRED() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_STOREERROROCCURRED; }
    public static var STOREERROROCCURRED(get, never) : UserEmailEventNameData
    #else
    public static final STOREERROROCCURRED : UserEmailEventNameData = new UserEmailEventNameData("Store Error Occurred")
    #end
    ;
    #if cpp
    private static var jvalue_STOREOUTOFMEMORY : UserEmailEventNameData;
    private static function get_STOREOUTOFMEMORY() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_STOREOUTOFMEMORY; }
    public static var STOREOUTOFMEMORY(get, never) : UserEmailEventNameData
    #else
    public static final STOREOUTOFMEMORY : UserEmailEventNameData = new UserEmailEventNameData("Store Out Of Memory Error")
    #end
    ;
    #if cpp
    private static var jvalue_STORECREATED : UserEmailEventNameData;
    private static function get_STORECREATED() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_STORECREATED; }
    public static var STORECREATED(get, never) : UserEmailEventNameData
    #else
    public static final STORECREATED : UserEmailEventNameData = new UserEmailEventNameData("Store Created")
    #end
    ;
    #if cpp
    private static var jvalue_STOREOPENED : UserEmailEventNameData;
    private static function get_STOREOPENED() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_STOREOPENED; }
    public static var STOREOPENED(get, never) : UserEmailEventNameData
    #else
    public static final STOREOPENED : UserEmailEventNameData = new UserEmailEventNameData("Store Opened")
    #end
    ;
    #if cpp
    private static var jvalue_STORECLOSED : UserEmailEventNameData;
    private static function get_STORECLOSED() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_STORECLOSED; }
    public static var STORECLOSED(get, never) : UserEmailEventNameData
    #else
    public static final STORECLOSED : UserEmailEventNameData = new UserEmailEventNameData("Store Closed")
    #end
    ;
    #if cpp
    private static var jvalue_STOREGENERATINGSTATICPAGES : UserEmailEventNameData;
    private static function get_STOREGENERATINGSTATICPAGES() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_STOREGENERATINGSTATICPAGES; }
    public static var STOREGENERATINGSTATICPAGES(get, never) : UserEmailEventNameData
    #else
    public static final STOREGENERATINGSTATICPAGES : UserEmailEventNameData = new UserEmailEventNameData("Store Generating Static Pages")
    #end
    ;
    #if cpp
    private static var jvalue_PRODUCTISOUT : UserEmailEventNameData;
    private static function get_PRODUCTISOUT() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_PRODUCTISOUT; }
    public static var PRODUCTISOUT(get, never) : UserEmailEventNameData
    #else
    public static final PRODUCTISOUT : UserEmailEventNameData = new UserEmailEventNameData("Product Is Out")
    #end
    ;
    #if cpp
    private static var jvalue_PRODUCTISAVAILABLE : UserEmailEventNameData;
    private static function get_PRODUCTISAVAILABLE() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_PRODUCTISAVAILABLE; }
    public static var PRODUCTISAVAILABLE(get, never) : UserEmailEventNameData
    #else
    public static final PRODUCTISAVAILABLE : UserEmailEventNameData = new UserEmailEventNameData("Product Is Available")
    #end
    ;
    #if cpp
    private static var jvalue_PRODUCTISOLD : UserEmailEventNameData;
    private static function get_PRODUCTISOLD() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_PRODUCTISOLD; }
    public static var PRODUCTISOLD(get, never) : UserEmailEventNameData
    #else
    public static final PRODUCTISOLD : UserEmailEventNameData = new UserEmailEventNameData("Product Is Old")
    #end
    ;
    #if cpp
    private static var jvalue_PRODUCTISONSALE : UserEmailEventNameData;
    private static function get_PRODUCTISONSALE() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_PRODUCTISONSALE; }
    public static var PRODUCTISONSALE(get, never) : UserEmailEventNameData
    #else
    public static final PRODUCTISONSALE : UserEmailEventNameData = new UserEmailEventNameData("Product Is On Sale")
    #end
    ;
    #if cpp
    private static var jvalue_PRODUCTSALEISOVER : UserEmailEventNameData;
    private static function get_PRODUCTSALEISOVER() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_PRODUCTSALEISOVER; }
    public static var PRODUCTSALEISOVER(get, never) : UserEmailEventNameData
    #else
    public static final PRODUCTSALEISOVER : UserEmailEventNameData = new UserEmailEventNameData("Product Sale Is Over")
    #end
    ;
    #if cpp
    private static var jvalue_ORDERPREPROCESSING : UserEmailEventNameData;
    private static function get_ORDERPREPROCESSING() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_ORDERPREPROCESSING; }
    public static var ORDERPREPROCESSING(get, never) : UserEmailEventNameData
    #else
    public static final ORDERPREPROCESSING : UserEmailEventNameData = new UserEmailEventNameData(OrderHistoryData.PREPROCESSING)
    #end
    ;
    #if cpp
    private static var jvalue_ORDERPROCESSING : UserEmailEventNameData;
    private static function get_ORDERPROCESSING() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_ORDERPROCESSING; }
    public static var ORDERPROCESSING(get, never) : UserEmailEventNameData
    #else
    public static final ORDERPROCESSING : UserEmailEventNameData = new UserEmailEventNameData(OrderHistoryData.PROCESSING)
    #end
    ;
    #if cpp
    private static var jvalue_ORDERCANCELLED : UserEmailEventNameData;
    private static function get_ORDERCANCELLED() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_ORDERCANCELLED; }
    public static var ORDERCANCELLED(get, never) : UserEmailEventNameData
    #else
    public static final ORDERCANCELLED : UserEmailEventNameData = new UserEmailEventNameData(OrderHistoryData.CANCELLED)
    #end
    ;
    #if cpp
    private static var jvalue_ORDERPARTIALLYSHIPPED : UserEmailEventNameData;
    private static function get_ORDERPARTIALLYSHIPPED() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_ORDERPARTIALLYSHIPPED; }
    public static var ORDERPARTIALLYSHIPPED(get, never) : UserEmailEventNameData
    #else
    public static final ORDERPARTIALLYSHIPPED : UserEmailEventNameData = new UserEmailEventNameData(OrderHistoryData.PARTIALLYSHIPPED)
    #end
    ;
    #if cpp
    private static var jvalue_ORDERSHIPPED : UserEmailEventNameData;
    private static function get_ORDERSHIPPED() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_ORDERSHIPPED; }
    public static var ORDERSHIPPED(get, never) : UserEmailEventNameData
    #else
    public static final ORDERSHIPPED : UserEmailEventNameData = new UserEmailEventNameData(OrderHistoryData.SHIPPED)
    #end
    ;
    #if cpp
    private static var jvalue_QUOTEREQUEST : UserEmailEventNameData;
    private static function get_QUOTEREQUEST() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_QUOTEREQUEST; }
    public static var QUOTEREQUEST(get, never) : UserEmailEventNameData
    #else
    public static final QUOTEREQUEST : UserEmailEventNameData = new UserEmailEventNameData("Quote Request")
    #end
    ;
    #if cpp
    private static var jvalue_NEWPASSWORD : UserEmailEventNameData;
    private static function get_NEWPASSWORD() : UserEmailEventNameData { ensureJavaStaticFields(); return jvalue_NEWPASSWORD; }
    public static var NEWPASSWORD(get, never) : UserEmailEventNameData
    #else
    public static final NEWPASSWORD : UserEmailEventNameData = new UserEmailEventNameData("New Password")
    #end
    ;
    public function isEvent(userEmailEventNameString : String) : Bool {
        return UserEmailEventNameData.userNameEvenNameHashMap.containsKey(userEmailEventNameString);
    }

    // throws Exception
    // synchronized
    public static function getInstance(userEmailEventNameString : String) : UserEmailEventNameData {
        var userEmailEventNameData : UserEmailEventNameData = (cast UserEmailEventNameData.userNameEvenNameHashMap.get(userEmailEventNameString) : UserEmailEventNameData);
        if (userEmailEventNameData == null) {
            throw new jre.lang.JavaException();
        } else {
            return userEmailEventNameData;
        }
    }

    public function toString() : String {
        return this.eventHandlerName;
    }

}

