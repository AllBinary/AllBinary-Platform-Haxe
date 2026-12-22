// Generated Code Do Not Modify
package org.allbinary.graphics.opengles;

import javax.microedition.khronos.opengles.GL10;
import org.allbinary.graphics.threed.min3d.renderer.processor.ObjectThreedOpenGLProcessor;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class EnableFacesShaderOpenGLProcessor extends ObjectThreedOpenGLProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new EnableFacesShaderOpenGLProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : EnableFacesShaderOpenGLProcessor;
    private static function get_instance() : EnableFacesShaderOpenGLProcessor { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : EnableFacesShaderOpenGLProcessor
    #else
    private static final instance : EnableFacesShaderOpenGLProcessor = new EnableFacesShaderOpenGLProcessor()
    #end
    ;
    public static function getInstance() : EnableFacesShaderOpenGLProcessor {
        return EnableFacesShaderOpenGLProcessor.instance;
    }

    public function new() {
        super();
    }

    public override function process(gl : GL10, anyType : Any) : Void {
    }

}

