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
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NoPlayerGameInput extends PlayerGameInput {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new NoPlayerGameInput();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : NoPlayerGameInput;
    private static function get_SINGLETON() : NoPlayerGameInput { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : NoPlayerGameInput
    #else
    private static final SINGLETON : NoPlayerGameInput = new NoPlayerGameInput()
    #end
    ;
    public static function getInstance() : NoPlayerGameInput {
        return NoPlayerGameInput.SINGLETON;
    }

    public function new() {
        super(new BasicArrayListD(), new BasicArrayListD(), -1);
    }

    // synchronized
    public override function onDownGameKeyEvent(gameKeyEvent : GameKeyEvent) : Void {
    }

    // synchronized
    public override function onUpGameKeyEvent(gameKeyEvent : GameKeyEvent) : Void {
    }

}

