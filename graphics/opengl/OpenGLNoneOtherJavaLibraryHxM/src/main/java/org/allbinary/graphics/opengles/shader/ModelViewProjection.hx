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
package org.allbinary.graphics.opengles.shader;

import org.allbinary.logic.NullUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ModelViewProjection {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ModelViewProjection();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ModelViewProjection;
    private static function get_instance() : ModelViewProjection { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ModelViewProjection
    #else
    private static final instance : ModelViewProjection = new ModelViewProjection()
    #end
    ;
    public static function getInstance() : ModelViewProjection {
        return ModelViewProjection.instance;
    }

    public function get() : haxe.ds.Vector<Float> {
        return NullUtil.getInstance().NULL_FLOAT_ARRAY;
    }

    public function new() {
    }
}

