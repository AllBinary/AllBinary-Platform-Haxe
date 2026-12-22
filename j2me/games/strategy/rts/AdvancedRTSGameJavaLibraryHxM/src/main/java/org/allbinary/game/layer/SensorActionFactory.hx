/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
package org.allbinary.game.layer;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class SensorActionFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new SensorActionFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : SensorActionFactory;
    private static function get_instance() : SensorActionFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : SensorActionFactory
    #else
    private static final instance : SensorActionFactory = new SensorActionFactory()
    #end
    ;
    public static function getInstance() : SensorActionFactory {
        return SensorActionFactory.instance;
    }

    public function new() {
    }

    public final ATTACK : SensorAction = new SensorAction("Attack");
    public final EVADE : SensorAction = new SensorAction("Evade");
}

