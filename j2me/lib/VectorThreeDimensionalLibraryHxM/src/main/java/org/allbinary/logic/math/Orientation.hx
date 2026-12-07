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
package org.allbinary.logic.math;

import org.allbinary.logic.string.StringMaker;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class Orientation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NONE = new Orientation(0, 0, 0);
            jvalue_SINGLETON = new Orientation(0, 0, 0);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NONE : Orientation;
    private static function get_NONE() : Orientation { ensureJavaStaticFields(); return jvalue_NONE; }
    private static function set_NONE(v : Orientation) : Orientation { ensureJavaStaticFields(); return jvalue_NONE = v; }
    public static var NONE(get, set) : Orientation
    #else
    public static var NONE : Orientation = new Orientation(0, 0, 0)
    #end
    ;
    #if cpp
    private static var jvalue_SINGLETON : Orientation;
    private static function get_SINGLETON() : Orientation { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static function set_SINGLETON(v : Orientation) : Orientation { ensureJavaStaticFields(); return jvalue_SINGLETON = v; }
    private static var SINGLETON(get, set) : Orientation
    #else
    private static var SINGLETON : Orientation = new Orientation(0, 0, 0)
    #end
    ;
    public var yaw : BasicDecimal = new BasicDecimal(0);
    public var pitch : BasicDecimal = new BasicDecimal(0);
    public var roll : BasicDecimal = new BasicDecimal(0);
    public static function getInstance(yaw : Int, pitch : Int, roll : Int) : Orientation {
        Orientation.SINGLETON.yaw.setint(yaw);
        Orientation.SINGLETON.pitch.setint(pitch);
        Orientation.SINGLETON.roll.setint(roll);
        return Orientation.SINGLETON;
    }

    public function new(yaw : Int, pitch : Int, roll : Int) {
        this.yaw.setint(yaw);
        this.pitch.setint(pitch);
        this.roll.setint(roll);
    }

    public function toString() : String {
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append("Y: ");
        stringBuffer.append(Std.string(this.yaw));
        stringBuffer.append(" P: ");
        stringBuffer.append(Std.string(this.pitch));
        stringBuffer.append(" R: ");
        stringBuffer.append(Std.string(this.roll));
        return Std.string(stringBuffer);
    }

}

