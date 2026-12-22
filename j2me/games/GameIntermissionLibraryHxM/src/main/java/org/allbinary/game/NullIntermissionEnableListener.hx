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
package org.allbinary.game;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullIntermissionEnableListener implements IntermissionEnableListenerInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new NullIntermissionEnableListener();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : IntermissionEnableListenerInterface;
    private static function get_SINGLETON() : IntermissionEnableListenerInterface { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : IntermissionEnableListenerInterface
    #else
    private static final SINGLETON : IntermissionEnableListenerInterface = new NullIntermissionEnableListener()
    #end
    ;
    public static function getInstance() : IntermissionEnableListenerInterface {
        return NullIntermissionEnableListener.SINGLETON;
    }

    public function new() {
    }

    public function notifyIntermission(enable : Bool) : Void {
    }

}

