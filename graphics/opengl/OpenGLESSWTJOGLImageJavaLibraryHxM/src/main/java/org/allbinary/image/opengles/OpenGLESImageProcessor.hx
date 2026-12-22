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
class OpenGLESImageProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLESImageProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLESImageProcessor;
    private static function get_instance() : OpenGLESImageProcessor { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLESImageProcessor
    #else
    private static final instance : OpenGLESImageProcessor = new OpenGLESImageProcessor()
    #end
    ;
    public static function getInstance() : OpenGLESImageProcessor {
        return OpenGLESImageProcessor.instance;
    }

    public function translate(gl : GL10, translateX : Float, translateY : Float) : Void {
        gl.glTranslatef(translateX, translateY, 0);
    }

    public function rotate(gl : GL10, angle : Float) : Void {
        gl.glRotatef(-angle, 0, 0, 1);
    }

    public function scale(gl : GL10, scaleX : Float, scaleY : Float) : Void {
        gl.glScalef(scaleX, scaleY, 1);
    }

    public function colorMask(gl : GL10, red : Float, green : Float, blue : Float, alpha : Float) : Void {
    }

    public function new() {
    }
}

