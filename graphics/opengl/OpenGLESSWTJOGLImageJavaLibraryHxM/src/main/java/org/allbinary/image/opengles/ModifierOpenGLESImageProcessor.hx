/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
package org.allbinary.image.opengles;

import javax.microedition.khronos.opengles.GL10;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ModifierOpenGLESImageProcessor extends OpenGLESImageProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instanceC = new ModifierOpenGLESImageProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instanceC : ModifierOpenGLESImageProcessor;
    private static function get_instanceC() : ModifierOpenGLESImageProcessor { ensureJavaStaticFields(); return jvalue_instanceC; }
    private static var instanceC(get, never) : ModifierOpenGLESImageProcessor
    #else
    private static final instanceC : ModifierOpenGLESImageProcessor = new ModifierOpenGLESImageProcessor()
    #end
    ;
    public static function getInstance() : ModifierOpenGLESImageProcessor {
        return ModifierOpenGLESImageProcessor.instanceC;
    }

    public override function colorMask(gl : GL10, red : Float, green : Float, blue : Float, alpha : Float) : Void {
        gl.glColor4f(red, green, blue, alpha);
    }

    public function new() {
        super();
    }
}

