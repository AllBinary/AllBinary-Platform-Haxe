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
package org.allbinary.game.input;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameInputStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GameInputStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GameInputStrings;
    private static function get_instance() : GameInputStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GameInputStrings
    #else
    private static final instance : GameInputStrings = new GameInputStrings()
    #end
    ;
    public static function getInstance() : GameInputStrings {
        return GameInputStrings.instance;
    }

    public final PROCESS_INPUT : String = "processInput";
    public final KEY_PRESSED : String = "keyPressed";
    public final KEY_RELEASED : String = "keyReleased";
    public final KEY_REPEATED : String = "keyRepeated";
    public final ON_PRESS_GAME_KEY : String = "onPressGameKeyEvent";
    public final ON_DOWN_GAME_KEY : String = "onDownGameKeyEvent";
    public final ON_UP_GAME_KEY : String = "onUpGameKeyEvent";
    public final NO_KEY : String = "Key Code Not Mapped For Game: ";
    public final ADD_KEY_EVENT : String = "addGameKeyEvent";
    public final REMOVE_KEY_EVENT : String = "removeGameKeyEvent";
    public final STRAFE_LEFT : String = "strafeLeft";
    public final STRAFE_RIGHT : String = "strafeRight";
    public final PROCESS_MOTION_INPUT : String = "processMotionInput";
    public final UDPATE_CURRENT_TOUCH_INPUT_FACTORY : String = "updateCurrentTouchInputFactory";
    public final ENABLE_PLAYER_GAME_INPUTS : String = "Enabling PlayerGameInputs: ";
    public final ENABLE_PLAYER_GAME_INPUT : String = "Enabling PlayerGameInput: ";
    public function new() {
    }
}

