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

import org.allbinary.android.AndroidInfoFactory;
import org.allbinary.android.input.api1.VirtualKeyboardAPI1;
import org.allbinary.android.input.api3.VirtualKeyboardAPI3;
import android.app.Activity;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class VirtualKeyboardFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_virtualKeyboard = VirtualKeyboard.NULL_VIRTUAL_KEYBOARD;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_virtualKeyboard : VirtualKeyboard;
    private static function get_virtualKeyboard() : VirtualKeyboard { ensureJavaStaticFields(); return jvalue_virtualKeyboard; }
    private static function set_virtualKeyboard(v : VirtualKeyboard) : VirtualKeyboard { ensureJavaStaticFields(); return jvalue_virtualKeyboard = v; }
    private static var virtualKeyboard(get, set) : VirtualKeyboard
    #else
    private static var virtualKeyboard : VirtualKeyboard = VirtualKeyboard.NULL_VIRTUAL_KEYBOARD
    #end
    ;
    public static function init(activity : Activity) : Void {
        var SDK_VERSION : Int = AndroidInfoFactory.getInstance().getVersion();
        if (SDK_VERSION <= 2) {
            VirtualKeyboardFactory.virtualKeyboard = new VirtualKeyboardAPI1(activity);
        } else {
            VirtualKeyboardFactory.virtualKeyboard = new VirtualKeyboardAPI3(activity);
        }
    }

    public static function getInstance() : VirtualKeyboard {
        return VirtualKeyboardFactory.virtualKeyboard;
    }

    public function new() {
    }
}

