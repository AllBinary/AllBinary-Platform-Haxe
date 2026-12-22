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

import javax.microedition.khronos.opengles.GL10;
import org.allbinary.graphics.opengles.NullOpenGLProcessorFactory;
import org.allbinary.graphics.opengles.OpenGLCapabilities;
import org.allbinary.graphics.opengles.OpenGLProcessor;

#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.graphics.opengles.shader) class NullShaderComposite extends ShaderComposite {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new NullShaderComposite_Anon_instance_1(OpenGLCapabilities.getInstance().VERSION_2_0, haxe.ds.Vector.fromArrayCopy(([new Shader(), new Shader()] : Array<Shader>)), CompositeShaderUpdater.getInstance(), ShaderInitializer.getInstance(), ModelViewProjection.getInstance(), NullOpenGLProcessorFactory.getInstance(), NullOpenGLProcessorFactory.getInstance(), NullOpenGLProcessorFactory.getInstance());
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : NullShaderComposite;
    private static function get_instance() : NullShaderComposite { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : NullShaderComposite
    #else
    private static final instance : NullShaderComposite = new NullShaderComposite_Anon_instance_1(OpenGLCapabilities.getInstance().VERSION_2_0, haxe.ds.Vector.fromArrayCopy(([new Shader(), new Shader()] : Array<Shader>)), CompositeShaderUpdater.getInstance(), ShaderInitializer.getInstance(), ModelViewProjection.getInstance(), NullOpenGLProcessorFactory.getInstance(), NullOpenGLProcessorFactory.getInstance(), NullOpenGLProcessorFactory.getInstance())
    #end
    ;
    public static function getInstance() : ShaderComposite {
        return NullShaderComposite.instance;
    }

    public function new(requiresOpenGLVersion : String, shaderArray : haxe.ds.Vector<Shader>, compositeShaderUpdater : CompositeShaderUpdater, shaderInitializer : ShaderInitializer, modelViewProjection : ModelViewProjection, colorOpenGLProcessor : OpenGLProcessor, vertexOpenGLProcessor : OpenGLProcessor, disableProgramShaderOpenGLProcessor : OpenGLProcessor) {
        super(requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor);
        this.useProgramShaderOpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
    }

}

