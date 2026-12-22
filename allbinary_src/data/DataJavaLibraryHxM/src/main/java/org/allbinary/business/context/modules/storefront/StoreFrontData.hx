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
package org.allbinary.business.context.modules.storefront;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class StoreFrontData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new StoreFrontData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : StoreFrontData;
    private static function get_instance() : StoreFrontData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : StoreFrontData
    #else
    private static final instance : StoreFrontData = new StoreFrontData()
    #end
    ;
    public static function getInstance() : StoreFrontData {
        return StoreFrontData.instance;
    }

    public final CANCEL : String = "Cancel Store Front";
    public final SELECT : String = "Select Store Front";
    public final INSTALL : String = "Install Store Front";
    public final INSTALL_COMPLETE : String = "Install Store Front Complete";
    public final NAME : String = "STOREFRONT_NAME";
    public final CURRENTHOSTNAME : String = "STOREFRONT_CURRENTHOSTNAME";
    public final CURRENTHOSTNAMEPATH : String = "STOREFRONT_CURRENTHOSTNAMEPATH";
    public final CURRENTHOMEHOSTNAME : String = "STOREFRONT_CURRENTHOMEHOSTNAME";
    public final CURRENTHOMEHOSTNAMEPATH : String = "STOREFRONT_CURRENTHOMEHOSTNAMEPATH";
    public final HOMEHOSTNAME : String = "STOREFRONT_HOMEHOSTNAME";
    public final HOMEHOSTNAMEPATH : String = "STOREFRONT_HOMEHOSTNAMEPATH";
    public final HOSTNAME : String = "STOREFRONT_HOSTNAME";
    public final HOSTNAMEPATH : String = "STOREFRONT_HOSTNAMEPATH";
    public final TESTHOMEHOSTNAME : String = "STOREFRONT_TESTHOMEHOSTNAME";
    public final TESTHOMEHOSTNAMEPATH : String = "STOREFRONT_TESTHOMEHOSTNAMEPATH";
    public final TESTHOSTNAME : String = "STOREFRONT_TESTHOSTNAME";
    public final TESTHOSTNAMEPATH : String = "STOREFRONT_TESTHOSTNAMEPATH";
    public final IMAGEPATH : String = "STOREFRONT_IMAGEPATH";
    public final STATICPATH : String = "STOREFRONT_STATICPATH";
    public final CATEGORYPATH : String = "STOREFRONT_CATEGORYPATH";
    public final INVENTORYCONTROL : String = "STOREFRONT_INVENTORYCONTROL";
    public final CONFIGURATION : String = "STOREFRONT_CONFIGURATION";
    public final SUBSTORES : String = "STOREFRONT_SUBSTORES";
    public final TAGLOCATION : String = "STOREFRONT_TAGLOCATION";
    public final PACKAGELOCATION : String = "STOREFRONT_PACKAGELOCATION";
    public final FTP : String = "STOREFRONT_FTP";
    public final FTPPATH : String = "STOREFRONT_FTPPATH";
    public final FTPUSERNAME : String = "STOREFRONT_FTPUSERNAME";
    public final FTPPASSWORD : String = "STOREFRONT_FTPPASSWORD";
    public final TESTFTP : String = "STOREFRONT_TESTFTP";
    public final TESTFTPPATH : String = "STOREFRONT_TESTFTPPATH";
    public final TESTFTPUSERNAME : String = "STOREFRONT_TESTFTPUSERNAME";
    public final TESTFTPPASSWORD : String = "STOREFRONT_TESTFTPPASSWORD";
    public final SELECTSTORENAME : String = "STOREFRONT_SELECTSTORENAME";
    public function new() {
    }
}

