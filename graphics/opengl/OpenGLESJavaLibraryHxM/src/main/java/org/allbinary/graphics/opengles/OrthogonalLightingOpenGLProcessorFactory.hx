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


#if cpp
@:cppFileCode('#include <mutex>')
#end
class OrthogonalLightingOpenGLProcessorFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OrthogonalLightingOpenGLProcessorFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OrthogonalLightingOpenGLProcessorFactory;
    private static function get_instance() : OrthogonalLightingOpenGLProcessorFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OrthogonalLightingOpenGLProcessorFactory
    #else
    private static final instance : OrthogonalLightingOpenGLProcessorFactory = new OrthogonalLightingOpenGLProcessorFactory()
    #end
    ;
    public static function getInstance() : OrthogonalLightingOpenGLProcessorFactory {
        return OrthogonalLightingOpenGLProcessorFactory.instance;
    }

    public var sceneLightingOrthogonalModeOpenGLProcessor : OpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
    public var sceneLightsOrthogonalModeOpenGLProcessor : OpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
    public function new() {
    }
}

