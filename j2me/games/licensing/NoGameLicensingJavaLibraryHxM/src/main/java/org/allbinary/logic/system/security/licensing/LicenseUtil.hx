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

import javax.microedition.lcdui.CommandListener;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class LicenseUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new LicenseUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : LicenseUtil;
    private static function get_instance() : LicenseUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : LicenseUtil
    #else
    private static final instance : LicenseUtil = new LicenseUtil()
    #end
    ;
    public static function getInstance() : LicenseUtil {
        return LicenseUtil.instance;
    }

    public function init() : Void {
    }

    // synchronized
    public function isRunning() : Bool {
        return false;
    }

    // synchronized
    public function setRunning(running : Bool) : Void {
    }

    public function shouldWait(commandListener : CommandListener) : Bool {
        return this.isRunning();
    }

    public function new() {
    }
}

