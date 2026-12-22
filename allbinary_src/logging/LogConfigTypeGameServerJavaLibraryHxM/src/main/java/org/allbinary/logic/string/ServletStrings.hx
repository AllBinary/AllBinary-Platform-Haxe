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
package org.allbinary.logic.string;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class ServletStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ServletStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ServletStrings;
    private static function get_instance() : ServletStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ServletStrings
    #else
    private static final instance : ServletStrings = new ServletStrings()
    #end
    ;
    public static function getInstance() : ServletStrings {
        return ServletStrings.instance;
    }

    public final DOPOST : String = "doPost";
    public final DOGET : String = "doGet";
    public final REQUEST_EXCEPTION : String = "Request Failed";
    public function new() {
    }
}

