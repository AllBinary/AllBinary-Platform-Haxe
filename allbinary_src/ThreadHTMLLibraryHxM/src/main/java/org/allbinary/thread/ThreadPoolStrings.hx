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
package org.allbinary.thread;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class ThreadPoolStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ThreadPoolStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ThreadPoolStrings;
    private static function get_instance() : ThreadPoolStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ThreadPoolStrings
    #else
    private static final instance : ThreadPoolStrings = new ThreadPoolStrings()
    #end
    ;
    public static function getInstance() : ThreadPoolStrings {
        return ThreadPoolStrings.instance;
    }

    public final ADD_TASK : String = "addTask";
    public final START_TASK : String = "Started Task: ";
    public final COMPLETE_TASK : String = "Completed Task: ";
    public function new() {
    }
}

