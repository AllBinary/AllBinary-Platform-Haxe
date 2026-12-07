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
package org.allbinary.game.displayable.canvas;

import javax.microedition.lcdui.NullCanvas;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.util.BasicArrayListUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NoMenuInputProcessor extends BasicMenuInputProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new NoMenuInputProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : NoMenuInputProcessor;
    private static function get_SINGLETON() : NoMenuInputProcessor { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : NoMenuInputProcessor
    #else
    private static final SINGLETON : NoMenuInputProcessor = new NoMenuInputProcessor()
    #end
    ;
    public static function getInstance() : NoMenuInputProcessor {
        return NoMenuInputProcessor.SINGLETON;
    }

    public function new() {
        super(BasicArrayListUtil.getInstance().getImmutableInstance(), -1, NullCanvas.NULL_CANVAS);
    }

    // synchronized
    public override function onDownGameKeyEvent(gameKeyEvent : GameKeyEvent) : Void {
    }

    // synchronized
    public override function onUpGameKeyEvent(gameKeyEvent : GameKeyEvent) : Void {
    }

    public override function onMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Void {
    }

}

