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
package org.allbinary.android.input;

import org.allbinary.input.event.VirtualKeyboardEvent;
import org.allbinary.logic.communication.log.ForcedLogUtil;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.logic.util.event.EventStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class VirtualKeyboard {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_VIRTUAL_KEYBOARD = new VirtualKeyboard();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_VIRTUAL_KEYBOARD : VirtualKeyboard;
    private static function get_NULL_VIRTUAL_KEYBOARD() : VirtualKeyboard { ensureJavaStaticFields(); return jvalue_NULL_VIRTUAL_KEYBOARD; }
    public static var NULL_VIRTUAL_KEYBOARD(get, never) : VirtualKeyboard
    #else
    public static final NULL_VIRTUAL_KEYBOARD : VirtualKeyboard = new VirtualKeyboard()
    #end
    ;
    public function onEvent(eventObject : AllBinaryEventObject) : Void {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }

    public function onVirtualKeyboardEvent(virtualKeyboardEvent : VirtualKeyboardEvent) : Void {
    }

    public function forceHide() : Void {
    }

    public function hide() : Void {
    }

    public function new() {
    }
}

