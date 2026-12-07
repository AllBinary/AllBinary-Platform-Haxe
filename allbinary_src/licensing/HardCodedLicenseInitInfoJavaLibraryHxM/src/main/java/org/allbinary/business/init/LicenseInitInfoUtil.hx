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


#if cpp
@:cppFileCode('#include <mutex>')
#end
class LicenseInitInfoUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new LicenseInitInfoUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : LicenseInitInfoUtil;
    private static function get_instance() : LicenseInitInfoUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : LicenseInitInfoUtil
    #else
    private static final instance : LicenseInitInfoUtil = new LicenseInitInfoUtil()
    #end
    ;
    public static function getInstance() : LicenseInitInfoUtil {
        return LicenseInitInfoUtil.instance;
    }

    public final INITFILENAME : String = "licenseinitdata.dat";
    public final ABOUT : String = "about";
    public final PRIVACY_POLICY : String = "privacy_policy";
    private final OFFICIAL_ALLBINARY_SERVICES_SERVER : String = "https://services.allbinary.com/LicServ/serverssl.php";
    // synchronized
    public function setFilePath(filePath : String) : Void {
    }

    public function new() {
    }

    // throws Exception
    // synchronized
    public function write(initData : LicenseInitInfo) : Void {
    }

    // throws Exception
    // synchronized
    public function read() : LicenseInitInfo {
        return this.readAgain(0);
    }

    // throws Exception
    // synchronized
    public function readAgain(initializeCounter : Int) : LicenseInitInfo {
        var licenseInitInfo : LicenseInitInfo = new LicenseInitInfo();
        licenseInitInfo.clearServers();
        licenseInitInfo.addServer(this.OFFICIAL_ALLBINARY_SERVICES_SERVER);
        return licenseInitInfo;
    }

}

