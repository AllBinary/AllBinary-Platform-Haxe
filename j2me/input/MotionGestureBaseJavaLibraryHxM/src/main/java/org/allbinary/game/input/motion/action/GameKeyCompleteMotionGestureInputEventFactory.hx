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
package org.allbinary.game.input.motion.action;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonLabels;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameKeyCompleteMotionGestureInputEventFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new GameKeyCompleteMotionGestureInputEventFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_SINGLETON : GameKeyCompleteMotionGestureInputEventFactory;
    private static function get_SINGLETON() : GameKeyCompleteMotionGestureInputEventFactory { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : GameKeyCompleteMotionGestureInputEventFactory
    #else
    private static final SINGLETON : GameKeyCompleteMotionGestureInputEventFactory = new GameKeyCompleteMotionGestureInputEventFactory()
    #end
    ;
    private final eventList : BasicArrayList = new BasicArrayListD();
    public static function getInstance() : GameKeyCompleteMotionGestureInputEventFactory {
        return GameKeyCompleteMotionGestureInputEventFactory.SINGLETON;
    }

    public function add(gameKeyCompleteMotionGestureInputEvent : GameKeyCompleteMotionGestureInputEvent) : Void {
        this.eventList.add(gameKeyCompleteMotionGestureInputEvent);
    }

    public function updateAll() : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(CommonLabels.getInstance().START_LABEL).appendint(this.eventList.size())), this, "updateAll");
        {
            var index : Int = this.eventList.size() - 1;
            while (index >= 0) {
            var gameKeyCompleteMotionGestureInputEvent : GameKeyCompleteMotionGestureInputEvent = (cast this.eventList.objectArray[index] : GameKeyCompleteMotionGestureInputEvent);
            gameKeyCompleteMotionGestureInputEvent.update();
                index--;
            }
        }
    }

    public function new() {
    }
}

