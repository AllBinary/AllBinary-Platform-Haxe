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


#if cpp
@:cppFileCode('#include <mutex>')
#end
class AngleIncrementInfoFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AngleIncrementInfoFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AngleIncrementInfoFactory;
    private static function get_instance() : AngleIncrementInfoFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AngleIncrementInfoFactory
    #else
    private static final instance : AngleIncrementInfoFactory = new AngleIncrementInfoFactory()
    #end
    ;
    public static function getInstance() : AngleIncrementInfoFactory {
        return AngleIncrementInfoFactory.instance;
    }

    private final angleIncrementInfo : haxe.ds.Vector<AngleIncrementInfo> = haxe.ds.Vector.fromArrayCopy([for (index in 0...jre.lang.JavaNumber.toInt(AngleFactory.getInstance().TOTAL_ANGLE)) null]);
    public function getAt(angleIncrement : Int) : AngleIncrementInfo {
        final halfAngleIncrement : Int = (angleIncrement >> 1);
        var angleIncrementInfo : AngleIncrementInfo = null;
        var angleIncrementInfoCanBeNull : AngleIncrementInfo = this.angleIncrementInfo[halfAngleIncrement];
        if (angleIncrementInfoCanBeNull == null) {
            angleIncrementInfo = new AngleIncrementInfo(angleIncrement);
            this.angleIncrementInfo[halfAngleIncrement] = angleIncrementInfo;
            return angleIncrementInfo;
        } else {
            angleIncrementInfo = angleIncrementInfoCanBeNull;
        }
        return angleIncrementInfo;
    }

    public function new() {
    }
}

