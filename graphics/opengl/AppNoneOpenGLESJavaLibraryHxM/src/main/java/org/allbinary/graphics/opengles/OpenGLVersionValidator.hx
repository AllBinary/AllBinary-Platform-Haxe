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
package org.allbinary.graphics.opengles;

import org.allbinary.graphics.opengles.shader.ShaderComposite;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLVersionValidator {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLVersionValidator();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLVersionValidator;
    private static function get_instance() : OpenGLVersionValidator { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLVersionValidator
    #else
    private static final instance : OpenGLVersionValidator = new OpenGLVersionValidator()
    #end
    ;
    public static function getInstance() : OpenGLVersionValidator {
        return OpenGLVersionValidator.instance;
    }

    public function isGL31OrHigher() : Bool {
        return false;
    }

    public function isAvailable(glVersionRequired : String) : Bool {
        return false;
    }

    public function setShaderComposite(shaderComposite : ShaderComposite, anyType : Any) : Void {
    }

    public var EGL_CONTEXT_CLIENT_VERSION_VALUE : Int = -1;
    public function new() {
    }
}

