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
package org.allbinary.graphics.j2me.workarea.tools;

import org.allbinary.animation.VectorRotationGenerator;
import org.allbinary.graphics.GPoint;
import org.allbinary.math.AngleFactory;
import org.allbinary.util.BasicArrayList;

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

    // throws Exception
    public function doTransforms(pointVector : BasicArrayList, angle : Null<Float>, fulcrumPoint : GPoint) : BasicArrayList {
        return VectorRotationGenerator.getInstance().getListAtAngle(fulcrumPoint.getX(), fulcrumPoint.getY(), pointVector, AngleFactory.getInstance().getAt(jre.lang.JavaNumber.toInt(angle)));
    }

    public function new() {
    }
}

