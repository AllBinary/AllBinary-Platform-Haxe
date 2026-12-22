/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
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
package org.allbinary.graphics.displayable.screen;

import javax.microedition.lcdui.Canvas;
import javax.microedition.lcdui.Command;
import javax.microedition.lcdui.CommandListener;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AboutCommandProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AboutCommandProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AboutCommandProcessor;
    private static function get_instance() : AboutCommandProcessor { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AboutCommandProcessor
    #else
    private static final instance : AboutCommandProcessor = new AboutCommandProcessor()
    #end
    ;
    public static function getInstance() : AboutCommandProcessor {
        return AboutCommandProcessor.instance;
    }

    public function process(midletCommandListener : CommandListener, command : Command, canvas : Canvas) : Void {
        midletCommandListener.commandAction(command, canvas);
    }

    public function new() {
    }
}

