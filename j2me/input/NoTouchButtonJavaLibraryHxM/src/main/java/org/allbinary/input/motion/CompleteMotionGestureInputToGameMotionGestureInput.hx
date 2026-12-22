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
package org.allbinary.input.motion;

import org.allbinary.logic.communication.log.PreLogUtil;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class CompleteMotionGestureInputToGameMotionGestureInput {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new CompleteMotionGestureInputToGameMotionGestureInput();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : CompleteMotionGestureInputToGameMotionGestureInput;
    private static function get_instance() : CompleteMotionGestureInputToGameMotionGestureInput { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : CompleteMotionGestureInputToGameMotionGestureInput
    #else
    private static final instance : CompleteMotionGestureInputToGameMotionGestureInput = new CompleteMotionGestureInputToGameMotionGestureInput()
    #end
    ;
    public static function getInstance() : CompleteMotionGestureInputToGameMotionGestureInput {
        return CompleteMotionGestureInputToGameMotionGestureInput.instance;
    }

    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    public function init() : Void {
        PreLogUtil.put("No Touch Button = No Compound Motion Gestures", this, this.commonStrings.INIT);
    }

    public function new() {
    }
}

