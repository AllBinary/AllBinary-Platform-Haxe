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
package org.allbinary.game.input.mapping.event;

import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.logic.util.event.EventListenerInterface;
import org.allbinary.logic.util.event.handler.BasicEventHandler;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class InputMappingEventHandler extends BasicEventHandler {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_gameKeyEventHandler = new InputMappingEventHandler();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_gameKeyEventHandler : InputMappingEventHandler;
    private static function get_gameKeyEventHandler() : InputMappingEventHandler { ensureJavaStaticFields(); return jvalue_gameKeyEventHandler; }
    private static var gameKeyEventHandler(get, never) : InputMappingEventHandler
    #else
    private static final gameKeyEventHandler : InputMappingEventHandler = new InputMappingEventHandler()
    #end
    ;
    public function new() {
        super();
    }

    public static function getInstance() : InputMappingEventHandler {
        return InputMappingEventHandler.gameKeyEventHandler;
    }

    // throws Exception
    public override function process(eventObject : AllBinaryEventObject, eventListenerInterface : EventListenerInterface) : Void {
        final inputMappingEventListenerInterface : InputMappingEventListenerInterface = (cast eventListenerInterface : InputMappingEventListenerInterface);
        inputMappingEventListenerInterface.onInputMappingEvent((cast eventObject : InputMappingEvent));
    }

}

