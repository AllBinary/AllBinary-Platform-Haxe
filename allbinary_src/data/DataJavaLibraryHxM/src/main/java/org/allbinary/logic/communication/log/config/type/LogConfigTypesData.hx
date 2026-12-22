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
class LogConfigTypesData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new LogConfigTypesData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : LogConfigTypesData;
    private static function get_instance() : LogConfigTypesData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : LogConfigTypesData
    #else
    private static final instance : LogConfigTypesData = new LogConfigTypesData()
    #end
    ;
    public static function getInstance() : LogConfigTypesData {
        return LogConfigTypesData.instance;
    }

    public final NAME : String = "LOG_CONFIG_TYPES_NAME";
    public final DESCRIPTION : String = "LOG_CONFIG_TYPES_DESCRIPTION";
    public function new() {
    }
}

