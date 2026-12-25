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
package org.allbinary.logic.math;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class J2SEMath {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new J2SEMath();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : J2SEMath;
    private static function get_instance() : J2SEMath { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : J2SEMath
    #else
    private static final instance : J2SEMath = new J2SEMath()
    #end
    ;
    public static function getInstance() : J2SEMath {
        return J2SEMath.instance;
    }

    public function round(value : Float) : Int {
        return jre.lang.JavaMath.roundF(value);
    }

    public function abs(value : Float) : Float {
        return ((value < 0.0) ? -value : value);
    }

    public function absdouble(value : Float) : Float {
        return ((value < 0.0) ? -value : value);
    }

    public function new() {
    }
}

