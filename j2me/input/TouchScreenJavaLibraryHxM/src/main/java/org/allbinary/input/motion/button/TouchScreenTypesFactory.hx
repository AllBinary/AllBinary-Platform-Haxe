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
package org.allbinary.input.motion.button;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class TouchScreenTypesFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TouchScreenTypesFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : TouchScreenTypesFactory;
    private static function get_instance() : TouchScreenTypesFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TouchScreenTypesFactory
    #else
    private static final instance : TouchScreenTypesFactory = new TouchScreenTypesFactory()
    #end
    ;
    public static function getInstance() : TouchScreenTypesFactory {
        return TouchScreenTypesFactory.instance;
    }

    public final FINGER : TouchScreenType = new TouchScreenType("Finger");
    public final NOTOUCH : TouchScreenType = new TouchScreenType("No Touch");
    public final STYLUS : TouchScreenType = new TouchScreenType("Stylus");
    public final UNDEFINED : TouchScreenType = new TouchScreenType("Undefined");
    public function new() {
    }
}

