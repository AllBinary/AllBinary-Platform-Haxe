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
package org.allbinary.input.media.image;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.StdUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class InputImageType {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_hashMap = StdUtil.getInstance().createHashMap();
            jvalue_TYPE_VECTOR = new BasicArrayListD();
            jvalue_CAPTURE = new InputImageType("Capture", 0);
            jvalue_COMPARISON = new InputImageType("Comparison", 1);
            jvalue_MOTION = new InputImageType("Motion", 2);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_hashMap : HashMap<Dynamic, Dynamic>;
    private static function get_hashMap() : HashMap<Dynamic, Dynamic> { ensureJavaStaticFields(); return jvalue_hashMap; }
    private static function set_hashMap(v : HashMap<Dynamic, Dynamic>) : HashMap<Dynamic, Dynamic> { ensureJavaStaticFields(); return jvalue_hashMap = v; }
    private static var hashMap(get, set) : HashMap<Dynamic, Dynamic>
    #else
    private static var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap()
    #end
    ;
    #if cpp
    private static var jvalue_TYPE_VECTOR : BasicArrayList;
    private static function get_TYPE_VECTOR() : BasicArrayList { ensureJavaStaticFields(); return jvalue_TYPE_VECTOR; }
    private static var TYPE_VECTOR(get, never) : BasicArrayList
    #else
    private static final TYPE_VECTOR : BasicArrayList = new BasicArrayListD()
    #end
    ;
    #if cpp
    private static var jvalue_CAPTURE : InputImageType;
    private static function get_CAPTURE() : InputImageType { ensureJavaStaticFields(); return jvalue_CAPTURE; }
    private static function set_CAPTURE(v : InputImageType) : InputImageType { ensureJavaStaticFields(); return jvalue_CAPTURE = v; }
    public static var CAPTURE(get, set) : InputImageType
    #else
    public static var CAPTURE : InputImageType = new InputImageType("Capture", 0)
    #end
    ;
    #if cpp
    private static var jvalue_COMPARISON : InputImageType;
    private static function get_COMPARISON() : InputImageType { ensureJavaStaticFields(); return jvalue_COMPARISON; }
    private static function set_COMPARISON(v : InputImageType) : InputImageType { ensureJavaStaticFields(); return jvalue_COMPARISON = v; }
    public static var COMPARISON(get, set) : InputImageType
    #else
    public static var COMPARISON : InputImageType = new InputImageType("Comparison", 1)
    #end
    ;
    #if cpp
    private static var jvalue_MOTION : InputImageType;
    private static function get_MOTION() : InputImageType { ensureJavaStaticFields(); return jvalue_MOTION; }
    private static function set_MOTION(v : InputImageType) : InputImageType { ensureJavaStaticFields(); return jvalue_MOTION = v; }
    public static var MOTION(get, set) : InputImageType
    #else
    public static var MOTION : InputImageType = new InputImageType("Motion", 2)
    #end
    ;
    private final name : String;
    private final index : Int;
    public function new(name : String, index : Int) {
        this.name = name;
        this.index = index;
        InputImageType.TYPE_VECTOR.add(this);
        InputImageType.hashMap.put(this.getName(), this);
    }

    public function toString() : String {
        return "ImageType: " + this.getName();
    }

    public function getName() : String {
        return this.name;
    }

    public static function getInstance(imageTypeString : String) : InputImageType {
        return (cast InputImageType.hashMap.get(imageTypeString) : InputImageType);
    }

    public static function getAllAsVector() : BasicArrayList {
        return InputImageType.TYPE_VECTOR;
    }

    public function getIndex() : Int {
        return this.index;
    }

}

