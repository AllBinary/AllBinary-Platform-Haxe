/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
package org.allbinary.logic;

import jre.util.Vector;
//import jsinterop.annotations.JsType;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class VectorUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new VectorUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : VectorUtil;
    private static function get_instance() : VectorUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : VectorUtil
    #else
    private static final instance : VectorUtil = new VectorUtil()
    #end
    ;
    public static function getInstance() : VectorUtil {
        return VectorUtil.instance;
    }

    public function getSize(anyType : Any) : Int {
        final vector : Vector<Any> = (cast anyType : Vector<Any>);
        return vector.size();
    }

    public function elementAt(anyType : Any, index : Int) : Any {
        final vector : Vector<Any> = (cast anyType : Vector<Any>);
        return vector.elementAt(index);
    }

    public function new() {
    }
}

