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
package org.allbinary.vector;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class PointsUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PointsUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : PointsUtil;
    private static function get_instance() : PointsUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PointsUtil
    #else
    private static final instance : PointsUtil = new PointsUtil()
    #end
    ;
    public static function getInstance() : PointsUtil {
        return PointsUtil.instance;
    }

    public function adjustXY(points : haxe.ds.Vector<haxe.ds.Vector<haxe.ds.Vector<Int>>>, x : Int, y : Int) : haxe.ds.Vector<haxe.ds.Vector<haxe.ds.Vector<Int>>> {
        final size : Int = points.length;
        final newPoints : haxe.ds.Vector<haxe.ds.Vector<haxe.ds.Vector<Int>>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...0) haxe.ds.Vector.fromArrayCopy([for (index3 in 0...0) 0])])]);
        for (index in 0...size) {
            final size2 : Int = points[index].length;
            newPoints[index] = haxe.ds.Vector.fromArrayCopy([for (index in 0...size2) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...2) 0])]);
            for (index2 in 0...size2) {
                if (points[index][index2][0] != 1000) {
                    newPoints[index][index2][0] = points[index][index2][0] + x;
                    newPoints[index][index2][1] = points[index][index2][1] + y;
                } else {
                    newPoints[index][index2][0] = 1000;
                    newPoints[index][index2][1] = 1000;
                }
            }
        }
        return newPoints;
    }

    public function adjust(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            return this.adjust_intArrayArray_int(args[0], args[1]);
        }
        if (args.length == 3) {
            return this.adjust_intArrayArray_int_int(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: adjust");
    }

    public function adjust_intArrayArray_int(points : haxe.ds.Vector<haxe.ds.Vector<Int>>, both : Int) : haxe.ds.Vector<haxe.ds.Vector<Int>> {
        return this.adjust(points, both, both);
    }

    public function adjust_intArrayArray_int_int(points : haxe.ds.Vector<haxe.ds.Vector<Int>>, x : Int, y : Int) : haxe.ds.Vector<haxe.ds.Vector<Int>> {
        var newPoints : haxe.ds.Vector<haxe.ds.Vector<Int>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...points.length) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...2) 0])]);
        for (index2 in 0...points.length) {
            if (points[index2][0] != 1000) {
                newPoints[index2][0] = points[index2][0] + x;
                newPoints[index2][1] = points[index2][1] + y;
            } else {
                newPoints[index2][0] = 1000;
                newPoints[index2][1] = 1000;
            }
        }
        return newPoints;
    }

    public function new() {
    }
}

