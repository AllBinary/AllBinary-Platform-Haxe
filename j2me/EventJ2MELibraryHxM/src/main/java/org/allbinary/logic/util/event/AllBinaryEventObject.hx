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
package org.allbinary.logic.util.event;

//import jsinterop.annotations.JsType;
import org.allbinary.logic.NullUtil;
//import jsinterop.annotations.JsMethod;
//import jsinterop.annotations.JsConstructor;
//import jsinterop.annotations.JsProperty;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AllBinaryEventObject {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_EVENT = new AllBinaryEventObject(NullUtil.getInstance().NULL_OBJECT);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_EVENT : AllBinaryEventObject;
    private static function get_NULL_EVENT() : AllBinaryEventObject { ensureJavaStaticFields(); return jvalue_NULL_EVENT; }
    public static var NULL_EVENT(get, never) : AllBinaryEventObject
    #else
    public static final NULL_EVENT : AllBinaryEventObject = new AllBinaryEventObject(NullUtil.getInstance().NULL_OBJECT)
    #end
    ;
    private var source : Any;
    public function new(anyType : Any) {
        this.source = anyType;
    }

    public function getSource() : Any {
        return this.source;
    }

    public function setSource(source : Any) : Void {
        this.source = source;
    }

}

