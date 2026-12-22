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
package org.allbinary;

import android.app.Activity;
import android.os.Build;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AndroidUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_ACTIVITY = new Activity();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_ACTIVITY : Activity;
    private static function get_NULL_ACTIVITY() : Activity { ensureJavaStaticFields(); return jvalue_NULL_ACTIVITY; }
    public static var NULL_ACTIVITY(get, never) : Activity
    #else
    public static final NULL_ACTIVITY : Activity = new Activity()
    #end
    ;
    private static final version : Int = jre.lang.Integer.parseInt(Build.VERSION.SDK);
    public static function isMemoryRestrictive() : Bool {
        if (AndroidUtil.version < 30) {
            return true;
        }
        return false;
    }

    public static function isAndroid() : Bool {
        return true;
    }

    public function new() {
    }
}

