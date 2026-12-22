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
class LockedUtil implements LockedUtilInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new LockedUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : LockedUtil;
    private static function get_instance() : LockedUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : LockedUtil
    #else
    private static final instance : LockedUtil = new LockedUtil()
    #end
    ;
    public static function getInstance() : LockedUtil {
        return LockedUtil.instance;
    }

    public function isLocked() : Bool {
        return false;
    }

    public function isLockedFeature(lockableFeatrue : LockableFeature) : Bool {
        return false;
    }

    public function new() {
    }
}

