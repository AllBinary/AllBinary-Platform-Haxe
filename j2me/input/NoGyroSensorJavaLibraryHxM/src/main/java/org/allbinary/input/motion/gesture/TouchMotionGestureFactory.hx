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
package org.allbinary.input.motion.gesture;

import org.allbinary.game.input.InputFactory;
import org.allbinary.logic.NullUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TouchMotionGestureFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : TouchMotionGestureFactory {
        if (TouchMotionGestureFactory.instance == NullUtil.getInstance().NULL_OBJECT) {
            TouchMotionGestureFactory.instance = new TouchMotionGestureFactory();
        }
        return (cast TouchMotionGestureFactory.instance : TouchMotionGestureFactory);
    }

    public final LEFT : MotionGestureInput;
    public final RIGHT : MotionGestureInput;
    public final UP : MotionGestureInput;
    public final DOWN : MotionGestureInput;
    public final PRESSED : MotionGestureInput;
    public final RELEASED : MotionGestureInput;
    public final DIAGONAL_DOWN_RIGHT : MotionGestureInput;
    public final DIAGONAL_DOWN_LEFT : MotionGestureInput;
    public final DIAGONAL_UP_RIGHT : MotionGestureInput;
    public final DIAGONAL_UP_LEFT : MotionGestureInput;
    public final SCROLL_UP : MotionGestureInput;
    public final SCROLL_DOWN : MotionGestureInput;
    public final NO_MOTION : MotionGestureInput;
    public final LAST_MOTION : MotionGestureInput;
    public function new() {
        var MAX : Int = InputFactory.getInstance().MAX;
        this.LEFT = new MotionGestureInput(MAX - 3, "Left Touch");
        this.RIGHT = new MotionGestureInput(MAX - 4, "Right Touch");
        this.UP = new MotionGestureInput(MAX - 5, "Up Touch");
        this.DOWN = new MotionGestureInput(MAX - 6, "Down Touch");
        this.PRESSED = new MotionGestureInput(MAX - 7, "Screen Press");
        this.RELEASED = new MotionGestureInput(MAX - 8, "Released");
        this.DIAGONAL_DOWN_RIGHT = new MotionGestureInput(MAX - 9, "Diagonal Dn R");
        this.DIAGONAL_DOWN_LEFT = new MotionGestureInput(MAX - 10, "Diagonal Dn L");
        this.DIAGONAL_UP_RIGHT = new MotionGestureInput(MAX - 11, "Diagonal Up R");
        this.DIAGONAL_UP_LEFT = new MotionGestureInput(MAX - 12, "Diagonal Up L");
        this.SCROLL_UP = new MotionGestureInput(MAX - 13, "Scroll Up");
        this.SCROLL_DOWN = new MotionGestureInput(MAX - 14, "Scroll Down");
        this.NO_MOTION = new MotionGestureInput(MAX - 2, "No Motion");
        this.LAST_MOTION = new MotionGestureInput(MAX - 19, "Last Motion");
    }

}

