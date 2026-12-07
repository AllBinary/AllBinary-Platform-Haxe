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
package org.allbinary.graphics;

//import jsinterop.annotations.JsType;
//import jsinterop.annotations.JsMethod;
//import jsinterop.annotations.JsConstructor;
//import jsinterop.annotations.JsProperty;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PointFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PointFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : PointFactory;
    private static function get_instance() : PointFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PointFactory
    #else
    private static final instance : PointFactory = new PointFactory()
    #end
    ;
    public static function getInstance() : PointFactory {
        return PointFactory.instance;
    }

    public var ZERO_ZERO : GPoint;
    public function init() : Void {
    }

    public function new() {
        this.ZERO_ZERO = this.createXYZ(0, 0, 0);
    }

    public function createXY(x : Int, y : Int) : GPoint {
        return new GPoint(x, y, 0);
    }

    public function createXYZ(x : Int, y : Int, z : Int) : GPoint {
        return new GPoint(x, y, z);
    }

}

