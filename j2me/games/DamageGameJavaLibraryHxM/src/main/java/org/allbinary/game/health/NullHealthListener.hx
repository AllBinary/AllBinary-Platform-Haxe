/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary.game.health;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullHealthListener implements HealthListenerInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_HEALTH_LISTENER = new NullHealthListener();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_HEALTH_LISTENER : NullHealthListener;
    private static function get_NULL_HEALTH_LISTENER() : NullHealthListener { ensureJavaStaticFields(); return jvalue_NULL_HEALTH_LISTENER; }
    public static var NULL_HEALTH_LISTENER(get, never) : NullHealthListener
    #else
    public static final NULL_HEALTH_LISTENER : NullHealthListener = new NullHealthListener()
    #end
    ;
    public function onHealthChange() : Void {
    }

    public function new() {
    }
}

