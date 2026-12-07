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
package org.allbinary.game.displayable.canvas;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullDemoPaintable implements DemoPaintableInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_DEMO_PAINTABLE = new NullDemoPaintable();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_DEMO_PAINTABLE : NullDemoPaintable;
    private static function get_NULL_DEMO_PAINTABLE() : NullDemoPaintable { ensureJavaStaticFields(); return jvalue_NULL_DEMO_PAINTABLE; }
    public static var NULL_DEMO_PAINTABLE(get, never) : NullDemoPaintable
    #else
    public static final NULL_DEMO_PAINTABLE : NullDemoPaintable = new NullDemoPaintable()
    #end
    ;
    public function showGamePaintable() : Void {
    }

    public function new() {
    }
}

