/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
package org.allbinary.logic.util.event;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class EventStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new EventStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : EventStrings;
    private static function get_instance() : EventStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : EventStrings
    #else
    private static final instance : EventStrings = new EventStrings()
    #end
    ;
    public static function getInstance() : EventStrings {
        return EventStrings.instance;
    }

    public final PERFORMANCE_MESSAGE : String = "Use Custom onEvent Methods for needed optimization";
    public final TOTAL_LISTENERS : String = "Total Listeners: ";
    public final LISTENER_LABEL : String = " Listener: ";
    public final FIRE_EVENT : String = "fireEvent";
    public function new() {
    }
}

