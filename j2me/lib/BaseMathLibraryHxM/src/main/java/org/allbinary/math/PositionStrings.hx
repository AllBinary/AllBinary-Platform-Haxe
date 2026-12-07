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
package org.allbinary.math;

//import jsinterop.annotations.JsType;
//import jsinterop.annotations.JsMethod;
//import jsinterop.annotations.JsProperty;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PositionStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PositionStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : PositionStrings;
    private static function get_instance() : PositionStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PositionStrings
    #else
    private static final instance : PositionStrings = new PositionStrings()
    #end
    ;
    public static function getInstance() : PositionStrings {
        return PositionStrings.instance;
    }

    public final X : String = "x";
    public final Y : String = "y";
    public final X_LABEL : String = "x: ";
    public final Y_LABEL : String = "y: ";
    public final Z_LABEL : String = "z: ";
    public final DX_LABEL : String = "dx: ";
    public final DY_LABEL : String = "dy: ";
    public final DZ_LABEL : String = "dz: ";
    public function new() {
    }
}

