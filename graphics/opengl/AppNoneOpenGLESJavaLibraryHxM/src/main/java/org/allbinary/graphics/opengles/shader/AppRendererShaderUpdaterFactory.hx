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
class AppRendererShaderUpdaterFactory extends ShaderUpdater {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instanceC = new AppRendererShaderUpdaterFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instanceC : AppRendererShaderUpdaterFactory;
    private static function get_instanceC() : AppRendererShaderUpdaterFactory { ensureJavaStaticFields(); return jvalue_instanceC; }
    private static var instanceC(get, never) : AppRendererShaderUpdaterFactory
    #else
    private static final instanceC : AppRendererShaderUpdaterFactory = new AppRendererShaderUpdaterFactory()
    #end
    ;
    public static function getInstance() : AppRendererShaderUpdaterFactory {
        return AppRendererShaderUpdaterFactory.instanceC;
    }

    private final NULL_SHADER_COMPOSITE_ARRAY : haxe.ds.Vector<ShaderComposite>;
    public final shaderCompositeArray : haxe.ds.Vector<ShaderComposite>;
    private final shaderOpenGLProcessorArray : haxe.ds.Vector<ShaderOpenGLProcessor>;
    public function getTestShaders() : haxe.ds.Vector<ShaderOpenGLProcessor> {
        return this.shaderOpenGLProcessorArray;
    }

    public function setShaderComposite(object3d : Any) : Void {
    }

    public function new() {
        super();
        this.NULL_SHADER_COMPOSITE_ARRAY = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.shaderCompositeArray = this.NULL_SHADER_COMPOSITE_ARRAY;
        this.shaderOpenGLProcessorArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    }
}

