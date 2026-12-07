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


#if cpp
@:cppFileCode('#include <mutex>')
#end
class SimpleShaderInitializer extends ShaderInitializer {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instanceC = new SimpleShaderInitializer();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instanceC : SimpleShaderInitializer;
    private static function get_instanceC() : SimpleShaderInitializer { ensureJavaStaticFields(); return jvalue_instanceC; }
    private static var instanceC(get, never) : SimpleShaderInitializer
    #else
    private static final instanceC : SimpleShaderInitializer = new SimpleShaderInitializer()
    #end
    ;
    public static function getInstance() : SimpleShaderInitializer {
        return SimpleShaderInitializer.instanceC;
    }

    public function new() {
        super();
    }
}

