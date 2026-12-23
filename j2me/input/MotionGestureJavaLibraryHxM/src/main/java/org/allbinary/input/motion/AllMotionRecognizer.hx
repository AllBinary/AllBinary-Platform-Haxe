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
import org.allbinary.input.motion.button.TouchButtonRecognizer;
import org.allbinary.input.motion.gesture.MotionGestureRecognizer;
import org.allbinary.logic.communication.log.LogUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AllMotionRecognizer extends MotionRecognizer {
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

    public final logUtil : LogUtil;
    private final motionGestureRecognizer : MotionGestureRecognizer;
    private var touchButtonProcessing : Bool;
    private final touchButtonRecognizer : TouchButtonRecognizer;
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
        this.logUtil = LogUtil.getInstance();
        this.touchButtonProcessing = false;
        this.id = jre.lang.JavaField.op(AllMotionRecognizer.index++);
        this.motionGestureRecognizer = new MotionGestureRecognizer(this.id);
        this.touchButtonRecognizer = new TouchButtonRecognizer();
    }

    // throws Exception
    public override function processStartMotionEvent(x : Int, y : Int, deviceId : Int, modifiers : Int) : Void {
        if (this.touchButtonRecognizer.pressTouchButtonInput(x, y, deviceId)) {
            this.touchButtonProcessing = true;
        }
        if (!this.touchButtonProcessing) {
            final point : CustomGPoint = (cast AllMotionRecognizer.pointCircularPool.getNextInstance() : CustomGPoint);
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processPressedMotionEvent(point, deviceId, modifiers);
        }
    }

    // throws Exception
    public override function processEndMotionEvent(x : Int, y : Int, deviceId : Int, modifiers : Int) : Void {
        if (this.touchButtonRecognizer.releaseTouchButtonInput(x, y, deviceId)) {
        }
        if (!this.touchButtonProcessing) {
            final point : CustomGPoint = (cast AllMotionRecognizer.pointCircularPool.getNextInstance() : CustomGPoint);
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processReleasedMotionEvent(point, deviceId, modifiers);
        }
        if (this.touchButtonProcessing) {
            this.touchButtonProcessing = false;
        }
    }

    // throws Exception
    public override function processDraggedMotionEvent(x : Int, y : Int, deviceId : Int, modifiers : Int) : Void {
        if (this.touchButtonProcessing) {
            this.touchButtonRecognizer.pressTouchButtonInput(x, y, deviceId);
        }
        if (!this.touchButtonProcessing) {
            final point : CustomGPoint = (cast AllMotionRecognizer.pointCircularPool.getNextInstance() : CustomGPoint);
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processDraggedMotionEvent(point, deviceId, modifiers);
        }
    }

    private var lastX : Int = 0;
    private var lastY : Int = 0;
    // throws Exception
    public function processMovedMotionEvent(x : Int, y : Int, deviceId : Int, modifiers : Int) : Void {
        if (x != this.lastX || y != this.lastY) {
            this.lastX = x;
            this.lastY = y;
            final point : CustomGPoint = (cast AllMotionRecognizer.pointCircularPool.getNextInstance() : CustomGPoint);
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processMovedMotionEvent(point, deviceId, modifiers);
        }
    }

    // throws Exception
    public function processScrolledMotionEvent(x : Int, y : Int, deviceId : Int, modifiers : Int) : Void {
        final point : CustomGPoint = (cast AllMotionRecognizer.pointCircularPool.getNextInstance() : CustomGPoint);
        point.setX(x);
        point.setY(y);
        this.motionGestureRecognizer.processScrolledMotionEvent(point, deviceId, modifiers);
    }

    public function getMotionGestureRecognizer() : MotionGestureRecognizer {
        return this.motionGestureRecognizer;
    }

}

