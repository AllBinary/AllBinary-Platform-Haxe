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
class GameStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GameStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GameStrings;
    private static function get_instance() : GameStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GameStrings
    #else
    private static final instance : GameStrings = new GameStrings()
    #end
    ;
    public static function getInstance() : GameStrings {
        return GameStrings.instance;
    }

    public final PROCESS_TICK : String = "processTick";
    public final ON_GAME_INITIALIZED : String = "onGameInitialized";
    public final UPDATESURFACE : String = "updateSurface";
    public final ON_SET_DISPLAYABLE : String = "onSetDisplayable";
    public final UNPAUSE : String = "unPause";
    public final TOGGLE_MENU : String = "toggleMenu";
    public final SET_GAME_OVER : String = "setGameOver";
    public final GAME_STATE : String = "Game State: ";
    public final SET_GAME_STATE : String = "setGameState";
    public final STOP_GAME_CANVAS_RUNNABLE_INTERFACE : String = "stopGameCanvasRunnableInterface";
    public function new() {
    }
}

