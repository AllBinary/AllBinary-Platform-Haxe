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
package org.osgi.framework;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullServiceReferenceFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new NullServiceReferenceFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : NullServiceReferenceFactory;
    private static function get_instance() : NullServiceReferenceFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : NullServiceReferenceFactory
    #else
    private static final instance : NullServiceReferenceFactory = new NullServiceReferenceFactory()
    #end
    ;
    public static function getInstance() : NullServiceReferenceFactory {
        return NullServiceReferenceFactory.instance;
    }

    public var NULL_SERVICE_REFERENCE : NullServiceReference = new NullServiceReference();
    public function new() {
    }
}

