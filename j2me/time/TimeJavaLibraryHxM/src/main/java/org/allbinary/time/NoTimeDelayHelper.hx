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
package org.allbinary.time;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class NoTimeDelayHelper extends TimeDelayHelper {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new NoTimeDelayHelper();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : NoTimeDelayHelper;
    private static function get_SINGLETON() : NoTimeDelayHelper { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    public static var SINGLETON(get, never) : NoTimeDelayHelper
    #else
    public static final SINGLETON : NoTimeDelayHelper = new NoTimeDelayHelper()
    #end
    ;
    public function new() {
        super(0);
    }

    public override function isTimeTNT() : Bool {
        return true;
    }

    public override function isTimeSinceTNT(delay : Int) : Bool {
        return true;
    }

    public override function isTime(currentTime : haxe.Int64) : Bool {
        return true;
    }

    public override function isTimeSince(delay : Int, currentTime : haxe.Int64) : Bool {
        return true;
    }

}

