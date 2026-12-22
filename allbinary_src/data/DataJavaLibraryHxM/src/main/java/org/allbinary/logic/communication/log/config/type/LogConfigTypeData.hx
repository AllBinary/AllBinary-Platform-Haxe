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
package org.allbinary.logic.communication.log.config.type;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class LogConfigTypeData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new LogConfigTypeData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : LogConfigTypeData;
    private static function get_instance() : LogConfigTypeData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : LogConfigTypeData
    #else
    private static final instance : LogConfigTypeData = new LogConfigTypeData()
    #end
    ;
    public static function getInstance() : LogConfigTypeData {
        return LogConfigTypeData.instance;
    }

    public function new() {
    }

    public final NAME : String = "LOG_CONFIG_TYPE_NAME";
    public final DESCRIPTION : String = "LOG_CONFIG_TYPE_DESCRIPTION";
}

