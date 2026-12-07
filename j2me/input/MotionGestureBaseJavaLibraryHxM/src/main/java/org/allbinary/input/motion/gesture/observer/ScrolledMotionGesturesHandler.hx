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
package org.allbinary.input.motion.gesture.observer;

import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.logic.util.event.EventListenerInterface;
import org.allbinary.logic.util.event.handler.BasicEventHandler;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ScrolledMotionGesturesHandler extends BasicEventHandler {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new ScrolledMotionGesturesHandler();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : ScrolledMotionGesturesHandler;
    private static function get_SINGLETON() : ScrolledMotionGesturesHandler { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : ScrolledMotionGesturesHandler
    #else
    private static final SINGLETON : ScrolledMotionGesturesHandler = new ScrolledMotionGesturesHandler()
    #end
    ;
    public static function getInstance() : ScrolledMotionGesturesHandler {
        return ScrolledMotionGesturesHandler.SINGLETON;
    }

    public function new() {
        super();
    }

    // throws Exception
    public override function process(eventObject : AllBinaryEventObject, eventListenerInterface : EventListenerInterface) : Void {
        final baseMotionGestureEventListener : BaseMotionGestureEventListener = (cast eventListenerInterface : BaseMotionGestureEventListener);
        baseMotionGestureEventListener.onScrolledMotionGestureEvent((cast eventObject : MotionGestureEvent));
    }

}

