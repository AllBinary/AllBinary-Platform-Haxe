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
package org.allbinary.graphics;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GraphicsStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GraphicsStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GraphicsStrings;
    private static function get_instance() : GraphicsStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GraphicsStrings
    #else
    private static final instance : GraphicsStrings = new GraphicsStrings()
    #end
    ;
    public static function getInstance() : GraphicsStrings {
        return GraphicsStrings.instance;
    }

    public final ANIMATION : String = "animation";
    public final ANGLE : String = "angle";
    public final MOVEMENT_ANGLE : String = "movement_angle";
    public final ROTATION : String = "rotation";
    public final OPACITY : String = "opacity";
    public final HTML : String = "HTML";
    public final WIDTH : String = "width";
    public final HEIGHT : String = "height";
    public function new() {
    }
}

