/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2009 AllBinary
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
package org.allbinary.android.input.motion;

import android.view.MotionEvent;
import org.allbinary.game.input.motion.action.SingleKeyPressGameKeyFromMotionGestureEventListener;
import org.allbinary.input.motion.trackball.action.DownTrackballInputToGameKeyEventAction;
import org.allbinary.input.motion.trackball.action.LeftTrackballInputToGameKeyEventAction;
import org.allbinary.input.motion.trackball.action.RightTrackballInputToGameKeyEventAction;
import org.allbinary.input.motion.trackball.action.UpTrackballInputToGameKeyEventAction;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TrackballGameInputMotionEventProcessor extends MotionEventProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_PROCESSOR = new TrackballGameInputMotionEventProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil;
    #if cpp
    private static var jvalue_PROCESSOR : TrackballGameInputMotionEventProcessor;
    private static function get_PROCESSOR() : TrackballGameInputMotionEventProcessor { ensureJavaStaticFields(); return jvalue_PROCESSOR; }
    private static function set_PROCESSOR(v : TrackballGameInputMotionEventProcessor) : TrackballGameInputMotionEventProcessor { ensureJavaStaticFields(); return jvalue_PROCESSOR = v; }
    private static var PROCESSOR(get, set) : TrackballGameInputMotionEventProcessor
    #else
    private static var PROCESSOR : TrackballGameInputMotionEventProcessor = new TrackballGameInputMotionEventProcessor()
    #end
    ;
    public static function getInstance() : TrackballGameInputMotionEventProcessor {
        return TrackballGameInputMotionEventProcessor.PROCESSOR;
    }

    private final listener : SingleKeyPressGameKeyFromMotionGestureEventListener;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.listener = new SingleKeyPressGameKeyFromMotionGestureEventListener();
        this.commonStrings = CommonStrings.getInstance();
    }

    private final commonStrings : CommonStrings;
    public override function process(motionEvent : MotionEvent) : Void {
        try {
            var x : Float = motionEvent.getX();
            var y : Float = motionEvent.getY();
            if (x < 0.0) {
                this.listener.onCompleteMotionGestureInputEvent(LeftTrackballInputToGameKeyEventAction.getInstance());
            } else if (x > 0.0) {
                this.listener.onCompleteMotionGestureInputEvent(RightTrackballInputToGameKeyEventAction.getInstance());
            }
            if (y < 0.0) {
                this.listener.onCompleteMotionGestureInputEvent(UpTrackballInputToGameKeyEventAction.getInstance());
            } else if (y > 0.0) {
                this.listener.onCompleteMotionGestureInputEvent(DownTrackballInputToGameKeyEventAction.getInstance());
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
    }

}

