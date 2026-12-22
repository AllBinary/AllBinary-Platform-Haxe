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
package org.allbinary.logic;

//import jsinterop.annotations.JsType;
//import jsinterop.annotations.JsProperty;
//import jsinterop.annotations.JsMethod;
import org.allbinary.util.ABHashMap;
import org.allbinary.util.ABHashtable;
import org.allbinary.util.ABStack;
import org.allbinary.util.ABVector;

//ActualPlatform
#if cpp
@:cppFileCode('#include <mutex>')
#end
class StdUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new StdUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : StdUtil;
    private static function get_instance() : StdUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : StdUtil
    #else
    private static final instance : StdUtil = new StdUtil()
    #end
    ;
    public static function getInstance() : StdUtil {
        return StdUtil.instance;
    }

    public final EMPTY_VECTOR : ABVector<Any>;
    public final NULL_TABLE : ABHashtable<Any, Any>;
    public final NULL_MAP : ABHashMap<Any, Any>;
    public function createStack() : ABStack<Any> {
        return new ABStack<Any>();
    }

    public function createVector() : ABVector<Any> {
        return new ABVector<Any>();
    }

    public function createHashtable() : ABHashtable<Any, Any> {
        return new ABHashtable<Any, Any>();
    }

    public function createHashMap() : ABHashMap<Any, Any> {
        return new ABHashMap<Any, Any>();
    }

    public function new() {
        this.EMPTY_VECTOR = this.createVector();
        this.NULL_TABLE = this.createHashtable();
        this.NULL_MAP = this.createHashMap();
    }
}

