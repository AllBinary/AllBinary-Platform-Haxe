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
package org.allbinary.game.graphics.hud;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasicHudFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new BasicHudFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : BasicHudFactory;
    private static function get_instance() : BasicHudFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : BasicHudFactory
    #else
    private static final instance : BasicHudFactory = new BasicHudFactory()
    #end
    ;
    public static function getInstance() : BasicHudFactory {
        return BasicHudFactory.instance;
    }

    public function new() {
    }

    public final DIRECTION_EXCEPTION : String = "Only Horizontal Direction is Allowed Currently";
    public final VERTICAL : Int = 0;
    public final HORIZONTAL : Int = 1;
    public final BOTTOMLEFT : Int = 0;
    public final BOTTOMRIGHT : Int = 1;
    public final TOPLEFT : Int = 2;
    public final TOPRIGHT : Int = 3;
    public final BOTTOMCENTER : Int = 4;
    public final TOPCENTER : Int = 5;
    public final ABSOLUTE : Int = 6;
}

