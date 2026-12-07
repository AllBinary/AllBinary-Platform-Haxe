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
class OpenGLESImageDraw {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLESImageDraw();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLESImageDraw;
    private static function get_instance() : OpenGLESImageDraw { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLESImageDraw
    #else
    private static final instance : OpenGLESImageDraw = new OpenGLESImageDraw()
    #end
    ;
    public static function getInstance() : OpenGLESImageDraw {
        return OpenGLESImageDraw.instance;
    }

    public function drawRegion(gl : GL10, viewHeight : Int, x_src : Float, y_src : Float, width : Float, height : Float, x : Int, y : Int, z : Int) : Void {
    }

    public function draw(gl : GL10, x : Int, y : Int, z : Int) : Void {
    }

    public function new() {
    }
}

