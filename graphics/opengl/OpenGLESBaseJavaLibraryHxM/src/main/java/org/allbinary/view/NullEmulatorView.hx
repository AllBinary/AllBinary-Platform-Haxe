/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary.view;

import javax.microedition.lcdui.Displayable;
import javax.microedition.midlet.MIDlet;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullEmulatorView implements EmulatorViewInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_EMULATOR_VIEW = new NullEmulatorView();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_EMULATOR_VIEW : NullEmulatorView;
    private static function get_NULL_EMULATOR_VIEW() : NullEmulatorView { ensureJavaStaticFields(); return jvalue_NULL_EMULATOR_VIEW; }
    public static var NULL_EMULATOR_VIEW(get, never) : NullEmulatorView
    #else
    public static final NULL_EMULATOR_VIEW : NullEmulatorView = new NullEmulatorView()
    #end
    ;
    public function setMidlet(midlet : MIDlet) : Void {
    }

    public function onEmulatorInitComplete(midletActivity : Any) : Void {
    }

    public function onSetDisplayable(displayable : Displayable) : Void {
    }

    public function new() {
    }
}

