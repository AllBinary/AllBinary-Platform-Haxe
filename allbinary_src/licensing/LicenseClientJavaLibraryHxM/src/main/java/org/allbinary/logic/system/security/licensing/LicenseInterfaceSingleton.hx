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
package org.allbinary.logic.system.security.licensing;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class LicenseInterfaceSingleton {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_licenseInterface = AbeNoLicense.getInstance();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_licenseInterface : AbeLicenseInterface;
    private static function get_licenseInterface() : AbeLicenseInterface { ensureJavaStaticFields(); return jvalue_licenseInterface; }
    private static function set_licenseInterface(v : AbeLicenseInterface) : AbeLicenseInterface { ensureJavaStaticFields(); return jvalue_licenseInterface = v; }
    private static var licenseInterface(get, set) : AbeLicenseInterface
    #else
    private static var licenseInterface : AbeLicenseInterface = AbeNoLicense.getInstance()
    #end
    ;
    public static function getInstance() : AbeLicenseInterface {
        return LicenseInterfaceSingleton.licenseInterface;
    }

    public static function init(licenseInterface : AbeLicenseInterface) : Void {
        if (licenseInterface != null) {
            LicenseInterfaceSingleton.licenseInterface = licenseInterface;
        }
    }

    public function new() {
    }
}

