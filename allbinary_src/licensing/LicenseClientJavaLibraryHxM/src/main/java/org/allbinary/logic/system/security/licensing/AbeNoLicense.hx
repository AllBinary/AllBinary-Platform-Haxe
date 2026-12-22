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

import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AbeNoLicense implements AbeLicenseInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_abeNoLicense = new AbeNoLicense();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_abeNoLicense : AbeNoLicense;
    private static function get_abeNoLicense() : AbeNoLicense { ensureJavaStaticFields(); return jvalue_abeNoLicense; }
    private static function set_abeNoLicense(v : AbeNoLicense) : AbeNoLicense { ensureJavaStaticFields(); return jvalue_abeNoLicense = v; }
    private static var abeNoLicense(get, set) : AbeNoLicense
    #else
    private static var abeNoLicense : AbeNoLicense = new AbeNoLicense()
    #end
    ;
    public var serverVector : BasicArrayList = new BasicArrayListD();
    public function new() {
    }

    public static function getInstance() : AbeNoLicense {
        return AbeNoLicense.abeNoLicense;
    }

    public function hasKey() : Bool {
        return false;
    }

    public function getKey(keyName : String) : String {
        return StringUtil.getInstance().EMPTY_STRING;
    }

    public function getLicenseId() : String {
        return StringUtil.getInstance().EMPTY_STRING;
    }

    public function getSpecial() : String {
        return StringUtil.getInstance().EMPTY_STRING;
    }

    public function getServers() : BasicArrayList {
        return this.serverVector;
    }

    public function isValid() : Bool {
        return false;
    }

    public function getLicenseType() : LicenseType {
        return LicenseTypeFactory.getInstance().UNKNOWN;
    }

}

