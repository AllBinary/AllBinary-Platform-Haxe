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
package org.allbinary.graphics.opengles.renderer;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class RendererStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new RendererStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : RendererStrings;
    private static function get_instance() : RendererStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : RendererStrings
    #else
    private static final instance : RendererStrings = new RendererStrings()
    #end
    ;
    public static function getInstance() : RendererStrings {
        return RendererStrings.instance;
    }

    public final ON_SURFACE_CREATED : String = "onSurfaceCreated";
    public final ON_SURFACE_CHANGED : String = "onSurfaceChanged";
    public final ON_DRAW_FRAME : String = "onDrawFrame";
    public final ON_DRAW_FRAME_THREED : String = "onDrawFrameThreed";
    public final ON_DRAW_FRAME_2D : String = "onDrawFrame2d";
    public function new() {
    }
}

