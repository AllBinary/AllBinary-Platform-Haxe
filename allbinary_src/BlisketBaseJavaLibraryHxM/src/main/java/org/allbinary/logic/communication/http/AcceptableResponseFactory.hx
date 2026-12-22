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
package org.allbinary.logic.communication.http;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class AcceptableResponseFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AcceptableResponseFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AcceptableResponseFactory;
    private static function get_instance() : AcceptableResponseFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AcceptableResponseFactory
    #else
    private static final instance : AcceptableResponseFactory = new AcceptableResponseFactory()
    #end
    ;
    public static function getInstance() : AcceptableResponseFactory {
        return AcceptableResponseFactory.instance;
    }

    public final HTML : AcceptableResponse = new AcceptableResponse("text/html", "html", 0);
    public final WML : AcceptableResponse = new AcceptableResponse("text/wml", "wml", 1);
    public final VXML : AcceptableResponse = new AcceptableResponse("text/vxml", "vxml", 2);
    public function new() {
    }
}

