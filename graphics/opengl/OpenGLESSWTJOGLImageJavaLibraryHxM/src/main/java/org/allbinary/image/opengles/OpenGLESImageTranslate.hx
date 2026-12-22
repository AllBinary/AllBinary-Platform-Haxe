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
package org.allbinary.image.opengles;

import javax.microedition.khronos.opengles.GL10;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLESImageTranslate {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLESImageTranslate();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLESImageTranslate;
    private static function get_instance() : OpenGLESImageTranslate { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLESImageTranslate
    #else
    private static final instance : OpenGLESImageTranslate = new OpenGLESImageTranslate()
    #end
    ;
    public static function getInstance() : OpenGLESImageTranslate {
        return OpenGLESImageTranslate.instance;
    }

    public function translate(gl : GL10, openGLESImage : OpenGLESImage, x : Float, y : Float) : Void {
        openGLESImage.imageProcessor.translate(gl, x, y);
    }

    public function translate2(gl : GL10, openGLESImage : OpenGLESImage) : Void {
    }

    public function new() {
    }
}

