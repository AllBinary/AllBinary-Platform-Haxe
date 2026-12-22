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

import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;
import org.allbinary.graphics.opengles.renderer.RendererStrings;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ShaderUpdater {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ShaderUpdater();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ShaderUpdater;
    private static function get_instance() : ShaderUpdater { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ShaderUpdater
    #else
    private static final instance : ShaderUpdater = new ShaderUpdater()
    #end
    ;
    public static function getInstance() : ShaderUpdater {
        return ShaderUpdater.instance;
    }

    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    public final rendererStrings : RendererStrings = RendererStrings.getInstance();
    public function onSurfaceCreated(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            this.onSurfaceCreated_GL10_EGLConfig(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: onSurfaceCreated");
    }

    public function onSurfaceCreated_GL10_EGLConfig(gl : GL10, eglConfig : EGLConfig) : Void {
    }

    public function new() {
    }
}

