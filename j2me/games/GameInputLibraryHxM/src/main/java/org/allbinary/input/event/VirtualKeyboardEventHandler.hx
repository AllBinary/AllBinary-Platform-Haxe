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
package org.allbinary.input.event;

import org.allbinary.logic.java.bool.BooleanFactory;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.logic.util.event.EventListenerInterface;
import org.allbinary.logic.util.event.handler.BasicEventHandler;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class VirtualKeyboardEventHandler extends BasicEventHandler {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_gameKeyEventHandler = new VirtualKeyboardEventHandler();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_gameKeyEventHandler : VirtualKeyboardEventHandler;
    private static function get_gameKeyEventHandler() : VirtualKeyboardEventHandler { ensureJavaStaticFields(); return jvalue_gameKeyEventHandler; }
    private static var gameKeyEventHandler(get, never) : VirtualKeyboardEventHandler
    #else
    private static final gameKeyEventHandler : VirtualKeyboardEventHandler = new VirtualKeyboardEventHandler()
    #end
    ;
    public function new() {
        super();
        this.SHOW_EVENT = new VirtualKeyboardEvent(BooleanFactory.getInstance().TRUE);
        this.HIDE_EVENT = new VirtualKeyboardEvent(BooleanFactory.getInstance().FALSE);
    }

    public final SHOW_EVENT : VirtualKeyboardEvent;
    public final HIDE_EVENT : VirtualKeyboardEvent;
    public static function getInstance() : VirtualKeyboardEventHandler {
        return VirtualKeyboardEventHandler.gameKeyEventHandler;
    }

    // throws Exception
    public override function process(eventObject : AllBinaryEventObject, eventListenerInterface : EventListenerInterface) : Void {
        final virtualKeyboardEventListenerInterface : VirtualKeyboardEventListenerInterface = (cast eventListenerInterface : VirtualKeyboardEventListenerInterface);
        virtualKeyboardEventListenerInterface.onVirtualKeyboardEvent((cast eventObject : VirtualKeyboardEvent));
    }

    public function open() : Void {
        try {
            Sys.sleep(haxe.Int64.toInt(120) / 1000);
            this.fireEvent_AllBinaryEventObject(this.SHOW_EVENT);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "open", e);
        }
    }

    // throws Exception
    public function close() : Void {
        try {
            Sys.sleep(haxe.Int64.toInt(120) / 1000);
            this.fireEvent_AllBinaryEventObject(this.HIDE_EVENT);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CLOSE, e);
        }
    }

}

