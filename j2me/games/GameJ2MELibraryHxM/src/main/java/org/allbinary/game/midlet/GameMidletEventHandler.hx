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

import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.logic.util.event.EventListenerInterface;
import org.allbinary.logic.util.event.handler.BasicEventHandler;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameMidletEventHandler extends BasicEventHandler {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_gameKeyEventHandler = new GameMidletEventHandler();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_gameKeyEventHandler : GameMidletEventHandler;
    private static function get_gameKeyEventHandler() : GameMidletEventHandler { ensureJavaStaticFields(); return jvalue_gameKeyEventHandler; }
    private static var gameKeyEventHandler(get, never) : GameMidletEventHandler
    #else
    private static final gameKeyEventHandler : GameMidletEventHandler = new GameMidletEventHandler()
    #end
    ;
    public function new() {
        super();
    }

    public static function getInstance() : GameMidletEventHandler {
        return GameMidletEventHandler.gameKeyEventHandler;
    }

    // throws Exception
    public override function process(eventObject : AllBinaryEventObject, eventListenerInterface : EventListenerInterface) : Void {
        final gameMidletEventListener : GameMidletEventListener = (cast eventListenerInterface : GameMidletEventListener);
        gameMidletEventListener.onGameEnd(eventObject);
    }

}

