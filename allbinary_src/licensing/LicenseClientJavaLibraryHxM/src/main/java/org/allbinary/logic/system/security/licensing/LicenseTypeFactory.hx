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

import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class LicenseTypeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new LicenseTypeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : LicenseTypeFactory;
    private static function get_instance() : LicenseTypeFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : LicenseTypeFactory
    #else
    private static final instance : LicenseTypeFactory = new LicenseTypeFactory()
    #end
    ;
    public static function getInstance() : LicenseTypeFactory {
        return LicenseTypeFactory.instance;
    }

    public final UNKNOWN : LicenseType = new LicenseType(CommonStrings.getInstance().UNKNOWN);
    public final DEMO : LicenseType = new LicenseType("Demo");
    public final NORMAL : LicenseType = new LicenseType("Normal");
    public function getInstanceFor(name : String) : LicenseType {
        if (jre.lang.JavaObject.compareTo(this.DEMO.getName(), name) == 0) {
            return this.DEMO;
        } else if (jre.lang.JavaObject.compareTo(this.NORMAL.getName(), name) == 0) {
            return this.NORMAL;
        }
        return this.UNKNOWN;
    }

    public function new() {
    }
}

