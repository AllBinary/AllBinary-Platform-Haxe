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
package org.allbinary.input.gyro;

import org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface;
import org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener;
import org.allbinary.input.AllBinarySensor;
import org.allbinary.logic.math.Orientation;
import org.allbinary.logic.math.PrimitiveFloatUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AllBinaryOrientationSensor extends AllBinarySensor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_ALLBINARY_ORIENTATION_SENSOR = new AllBinaryOrientationSensor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_ALLBINARY_ORIENTATION_SENSOR : AllBinaryOrientationSensor;
    private static function get_NULL_ALLBINARY_ORIENTATION_SENSOR() : AllBinaryOrientationSensor { ensureJavaStaticFields(); return jvalue_NULL_ALLBINARY_ORIENTATION_SENSOR; }
    public static var NULL_ALLBINARY_ORIENTATION_SENSOR(get, never) : AllBinaryOrientationSensor
    #else
    public static final NULL_ALLBINARY_ORIENTATION_SENSOR : AllBinaryOrientationSensor = new AllBinaryOrientationSensor()
    #end
    ;
    public var sensorDataFloatArray : haxe.ds.Vector<Float>;
    public var listener : CompleteMotionGestureInputEventListenerInterface;
    public function setCompleteMotionGestureInputEventListener(completeMotionGestureInputEventListenerInterface : CompleteMotionGestureInputEventListenerInterface) : Void {
        this.listener = completeMotionGestureInputEventListenerInterface;
    }

    public function new() {
        super();
        this.sensorDataFloatArray = PrimitiveFloatUtil.getArrayInstance();
        this.listener = NoCompleteMotionGestureInputEventListener.getInstance();
    }

    // throws Exception
    public function getOrientation() : Orientation {
        throw new jre.lang.JavaException(this.commonStrings.NOT_IMPLEMENTED);
    }

}

