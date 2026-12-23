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

import org.allbinary.graphics.CustomGPoint;
import org.allbinary.graphics.GPointCircularPool;
import org.allbinary.input.motion.gesture.MotionGestureRecognizer;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GestureOnlyMotionRecognizer extends MotionRecognizer {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_pointCircularPool = new GPointCircularPool(40);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    private final motionGestureRecognizer : MotionGestureRecognizer;
    private final id : Int;
    private static var index : Int = 0;
    #if cpp
    private static var jvalue_pointCircularPool : GPointCircularPool;
    private static function get_pointCircularPool() : GPointCircularPool { ensureJavaStaticFields(); return jvalue_pointCircularPool; }
    private static var pointCircularPool(get, never) : GPointCircularPool
    #else
    private static final pointCircularPool : GPointCircularPool = new GPointCircularPool(40)
    #end
    ;
    public function new() {
        super();
        this.id = jre.lang.JavaField.op(GestureOnlyMotionRecognizer.index++);
        this.motionGestureRecognizer = new MotionGestureRecognizer(this.id);
    }

    // throws Exception
    public override function processStartMotionEvent(x : Int, y : Int, deviceId : Int, modifiers : Int) : Void {
        var point : CustomGPoint = (cast GestureOnlyMotionRecognizer.pointCircularPool.getNextInstance() : CustomGPoint);
        point.setX(x);
        point.setY(y);
        this.motionGestureRecognizer.processPressedMotionEvent(point, deviceId, modifiers);
    }

    // throws Exception
    public override function processEndMotionEvent(x : Int, y : Int, deviceId : Int, modifiers : Int) : Void {
        var point : CustomGPoint = (cast GestureOnlyMotionRecognizer.pointCircularPool.getNextInstance() : CustomGPoint);
        point.setX(x);
        point.setY(y);
        this.motionGestureRecognizer.processReleasedMotionEvent(point, deviceId, modifiers);
    }

    // throws Exception
    public override function processDraggedMotionEvent(x : Int, y : Int, deviceId : Int, modifiers : Int) : Void {
        var point : CustomGPoint = (cast GestureOnlyMotionRecognizer.pointCircularPool.getNextInstance() : CustomGPoint);
        point.setX(x);
        point.setY(y);
        this.motionGestureRecognizer.processDraggedMotionEvent(point, deviceId, modifiers);
    }

}

