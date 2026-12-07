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
package org.allbinary.game;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class PlayerTypesFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new PlayerTypesFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final PLAYER_TYPE_ONE : PlayerType = new PlayerType("Player Type One", 0);
    public final PLAYER_TYPE_TWO : PlayerType = new PlayerType("Player Type Two", 1);
    public final PLAYER_TYPE_THREE : PlayerType = new PlayerType("Player Type Three", 2);
    #if cpp
    private static var jvalue_SINGLETON : PlayerTypesFactory;
    private static function get_SINGLETON() : PlayerTypesFactory { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : PlayerTypesFactory
    #else
    private static final SINGLETON : PlayerTypesFactory = new PlayerTypesFactory()
    #end
    ;
    public static function getInstance() : PlayerTypesFactory {
        return PlayerTypesFactory.SINGLETON;
    }

    public function new() {
    }
}

