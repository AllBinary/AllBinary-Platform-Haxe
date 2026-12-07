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

import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.layer.AllBinaryLayerManager;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameInputProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GameInputProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GameInputProcessor;
    private static function get_instance() : GameInputProcessor { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GameInputProcessor
    #else
    private static final instance : GameInputProcessor = new GameInputProcessor()
    #end
    ;
    public static function getInstance() : GameInputProcessor {
        return GameInputProcessor.instance;
    }

    public function new() {
    }

    // throws Exception
    public function processEvent(allbinaryLayerManager : AllBinaryLayerManager, gameKeyEvent : GameKeyEvent) : Void {
    }

    // throws Exception
    public function processReleasedEvent(allbinaryLayerManager : AllBinaryLayerManager, gameKeyEvent : GameKeyEvent) : Void {
    }

    // throws Exception
    public function processAnalog(allbinaryLayerManager : AllBinaryLayerManager, gameKeyEvent : GameKeyEvent, analogValue : Int) : Void {
    }

    // throws Exception
    public function process(allbinaryLayerManager : AllBinaryLayerManager, keyAsInteger : Null<Int>) : Void {
    }

    // throws Exception
    public function processReleased(allbinaryLayerManager : AllBinaryLayerManager, keyAsInteger : Null<Int>) : Void {
    }

}

