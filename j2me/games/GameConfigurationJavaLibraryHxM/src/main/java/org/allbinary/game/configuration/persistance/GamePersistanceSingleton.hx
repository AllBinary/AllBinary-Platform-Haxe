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
package org.allbinary.game.configuration.persistance;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GamePersistanceSingleton extends KeyValuePersistance {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_GAME_PERSISTANCE = new GamePersistanceSingleton();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_GAME_PERSISTANCE : GamePersistanceSingleton;
    private static function get_GAME_PERSISTANCE() : GamePersistanceSingleton { ensureJavaStaticFields(); return jvalue_GAME_PERSISTANCE; }
    private static function set_GAME_PERSISTANCE(v : GamePersistanceSingleton) : GamePersistanceSingleton { ensureJavaStaticFields(); return jvalue_GAME_PERSISTANCE = v; }
    private static var GAME_PERSISTANCE(get, set) : GamePersistanceSingleton
    #else
    private static var GAME_PERSISTANCE : GamePersistanceSingleton = new GamePersistanceSingleton()
    #end
    ;
    public static function getInstance() : GamePersistanceSingleton {
        return GamePersistanceSingleton.GAME_PERSISTANCE;
    }

    public function new() {
        super(GamePersistanceStrings.getInstance().SAVED_GAME_RECORD_ID);
    }

}

