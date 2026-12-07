/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
package org.allbinary.game.ag.layer.hud.basic;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class HudResources {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new HudResources();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : HudResources;
    private static function get_instance() : HudResources { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : HudResources
    #else
    private static final instance : HudResources = new HudResources()
    #end
    ;
    public static function getInstance() : HudResources {
        return HudResources.instance;
    }

    public function new() {
    }

    public final RESOURCE_LIFE : String = "/hud_life_10_by_10.png";
    public final RESOURCE_HEALTH : String = "/hud_health_10_by_10.png";
}

