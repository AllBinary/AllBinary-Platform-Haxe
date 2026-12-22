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
package org.allbinary.math;

//import jsinterop.annotations.JsType;
//import jsinterop.annotations.JsMethod;
//import jsinterop.annotations.JsConstructor;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class FrameUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new FrameUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : FrameUtil;
    private static function get_instance() : FrameUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : FrameUtil
    #else
    private static final instance : FrameUtil = new FrameUtil()
    #end
    ;
    public static function getInstance() : FrameUtil {
        return FrameUtil.instance;
    }

    public function new() {
    }

    public function getFrameForAngle(angle : Int, angleIncrement : Int) : Int {
        return jre.lang.JavaMath.idiv(this.adjustAngleToFrameAngle(angle), angleIncrement);
    }

    public function getFrameAngle(frame : Int, angleIncrement : Int) : Int {
        final frameAngle : Int = angleIncrement * frame - 90;
        return this.adjustAngleToFrameAngle(frameAngle);
    }

    public function adjustAngleToFrameAngle(currentAngle : Int) : Int {
        final angleFactory : AngleFactory = AngleFactory.getInstance();
        if (currentAngle > 359) {
            currentAngle = (currentAngle - angleFactory.TOTAL_ANGLE);
            while (currentAngle > 359) {
                currentAngle = (currentAngle - angleFactory.TOTAL_ANGLE);
            }
        }
        if (currentAngle < 0) {
            currentAngle = (currentAngle + angleFactory.TOTAL_ANGLE);
            while (currentAngle < 0) {
                currentAngle = (currentAngle + angleFactory.TOTAL_ANGLE);
            }
        }
        return currentAngle;
    }

}

