/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2009 AllBinary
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
package org.allbinary.android.input.motion;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class NoMotionEventProcessor extends MotionEventProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new MotionEventProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : MotionEventProcessor;
    private static function get_SINGLETON() : MotionEventProcessor { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    public static var SINGLETON(get, never) : MotionEventProcessor
    #else
    public static final SINGLETON : MotionEventProcessor = new MotionEventProcessor()
    #end
    ;
    public static function getInstance() : MotionEventProcessor {
        return NoMotionEventProcessor.SINGLETON;
    }

    public function new() {
        super();
    }
}

