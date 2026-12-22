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
package org.allbinary.graphics.opengles.vbo;

import javax.microedition.khronos.opengles.GL10;
import org.allbinary.graphics.threed.min3d.renderer.processor.ObjectThreedOpenGLProcessor;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TextureAttributePointerVBOOpenGLProcessor extends ObjectThreedOpenGLProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TextureAttributePointerVBOOpenGLProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : TextureAttributePointerVBOOpenGLProcessor;
    private static function get_instance() : TextureAttributePointerVBOOpenGLProcessor { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TextureAttributePointerVBOOpenGLProcessor
    #else
    private static final instance : TextureAttributePointerVBOOpenGLProcessor = new TextureAttributePointerVBOOpenGLProcessor()
    #end
    ;
    public static function getInstance() : TextureAttributePointerVBOOpenGLProcessor {
        return TextureAttributePointerVBOOpenGLProcessor.instance;
    }

    public function new() {
        super();
    }

    public override function process(gl : GL10, anyType : Any) : Void {
        throw new jre.lang.JavaException();
    }

}

