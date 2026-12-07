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
package org.allbinary.game.midlet;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class DemoGameMidletStateFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_STATE = new DemoGameMidletStateFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_STATE : DemoGameMidletStateFactory;
    private static function get_STATE() : DemoGameMidletStateFactory { ensureJavaStaticFields(); return jvalue_STATE; }
    private static function set_STATE(v : DemoGameMidletStateFactory) : DemoGameMidletStateFactory { ensureJavaStaticFields(); return jvalue_STATE = v; }
    private static var STATE(get, set) : DemoGameMidletStateFactory
    #else
    private static var STATE : DemoGameMidletStateFactory = new DemoGameMidletStateFactory()
    #end
    ;
    public final NONE : DemoGameMidletState = new DemoGameMidletState();
    public final START_DEMO : DemoGameMidletState = new DemoGameMidletState();
    public final START_GAME : DemoGameMidletState = new DemoGameMidletState();
    public final START_INPUT_MAPPING : DemoGameMidletState = new DemoGameMidletState();
    public function new() {
    }

    public static function getInstance() : DemoGameMidletStateFactory {
        return DemoGameMidletStateFactory.STATE;
    }

}

