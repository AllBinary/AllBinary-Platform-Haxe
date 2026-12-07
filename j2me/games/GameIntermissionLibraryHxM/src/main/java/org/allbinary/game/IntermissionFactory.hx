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

import org.allbinary.game.state.GameState;
import org.allbinary.game.state.GameStateFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class IntermissionFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new IntermissionFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : IntermissionFactory;
    private static function get_instance() : IntermissionFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : IntermissionFactory
    #else
    private static final instance : IntermissionFactory = new IntermissionFactory()
    #end
    ;
    public static function getInstance() : IntermissionFactory {
        return IntermissionFactory.instance;
    }

    public final START_LEVEL_INTERMISSION_GAME_STATE : GameState = GameStateFactory.getInstance().createGameState("START_LEVEL_INTERMISSION_GAME_STATE");
    public final WAIT_LEVEL_INTERMISSION_GAME_STATE : GameState = GameStateFactory.getInstance().createGameState("WAIT_LEVEL_INTERMISSION_GAME_STATE");
    public final SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE : GameState = GameStateFactory.getInstance().createGameState("SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE");
    public final SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE : GameState = GameStateFactory.getInstance().createGameState("SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE");
    public function new() {
    }
}

