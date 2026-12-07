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

//ActualPlatform
#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new NullUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : NullUtil;
    private static function get_instance() : NullUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : NullUtil
    #else
    private static final instance : NullUtil = new NullUtil()
    #end
    ;
    public static function getInstance() : NullUtil {
        return NullUtil.instance;
    }

    public final NULL_OBJECT : Any = {};
    public final NULL_CLASS : Class<Dynamic>;
    public final NULL_OBJECT_ARRAY : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    public final NULL_CHAR_ARRAY : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    public final NULL_BYTE_ARRAY : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    public final NULL_SHORT_ARRAY_ARRAY : haxe.ds.Vector<haxe.ds.Vector<Int>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...0) 0])]);
    public final NULL_INT_ARRAY : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    public final NULL_INT_ARRAY_ARRAY : haxe.ds.Vector<haxe.ds.Vector<Int>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...0) 0])]);
    public final NULL_INT_ARRAY_ARRAY_ARRAY : haxe.ds.Vector<haxe.ds.Vector<haxe.ds.Vector<Int>>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...0) haxe.ds.Vector.fromArrayCopy([for (index3 in 0...0) 0])])]);
    public final NULL_FLOAT_ARRAY : haxe.ds.Vector<Float> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0.0]);
    public function new() {
        this.NULL_CLASS = std.Type.getClass(this.NULL_OBJECT);
    }
}

