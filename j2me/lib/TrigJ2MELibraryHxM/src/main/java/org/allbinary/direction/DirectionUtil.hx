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
package org.allbinary.direction;

import org.allbinary.math.Angle;
import org.allbinary.math.AngleFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class DirectionUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new DirectionUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : DirectionUtil;
    private static function get_instance() : DirectionUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : DirectionUtil
    #else
    private static final instance : DirectionUtil = new DirectionUtil()
    #end
    ;
    public static function getInstance() : DirectionUtil {
        return DirectionUtil.instance;
    }

    private var directionArray : haxe.ds.Vector<Angle> = haxe.ds.Vector.fromArrayCopy([for (index in 0...10) null]);
    private var directionArray2 : haxe.ds.Vector<Angle> = haxe.ds.Vector.fromArrayCopy([for (index in 0...10) null]);
    public function new() {
        var angleFactory : AngleFactory = AngleFactory.getInstance();
        var directionFactory : DirectionFactory = DirectionFactory.getInstance();
        this.directionArray[directionFactory.LEFT.getValue()] = angleFactory.LEFT;
        this.directionArray[directionFactory.RIGHT.getValue()] = angleFactory.RIGHT;
        this.directionArray[directionFactory.UP.getValue()] = angleFactory.UP;
        this.directionArray[directionFactory.DOWN.getValue()] = angleFactory.DOWN;
        this.directionArray2[directionFactory.LEFT.getValue()] = angleFactory.LEFT;
        this.directionArray2[directionFactory.RIGHT.getValue()] = angleFactory.RIGHT;
        this.directionArray2[directionFactory.UP.getValue()] = angleFactory.UP;
        this.directionArray2[directionFactory.DOWN.getValue()] = angleFactory.DOWN;
    }

    public function getAngle(direction : Direction) : Angle {
        return this.directionArray2[direction.getValue()];
    }

    public function getFrameAngle(direction : Direction) : Angle {
        return this.directionArray[direction.getValue()];
    }

}

