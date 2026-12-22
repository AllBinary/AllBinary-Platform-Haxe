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
package org.allbinary.business.forward;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class ForwardData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ForwardData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ForwardData;
    private static function get_instance() : ForwardData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ForwardData
    #else
    private static final instance : ForwardData = new ForwardData()
    #end
    ;
    public function new() {
    }

    public static function getInstance() : ForwardData {
        return ForwardData.instance;
    }

    public final PAGE : String = "FORWARD_PAGE";
    public final NAME : String = "FORWARD_NAME";
    public final VALUE : String = "FORWARD_VALUE";
}

