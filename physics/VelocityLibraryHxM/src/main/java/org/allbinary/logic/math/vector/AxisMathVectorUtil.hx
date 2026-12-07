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
package org.allbinary.logic.math.vector;

import org.allbinary.math.NoDecimalTrigTable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AxisMathVectorUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AxisMathVectorUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AxisMathVectorUtil;
    private static function get_instance() : AxisMathVectorUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AxisMathVectorUtil
    #else
    private static final instance : AxisMathVectorUtil = new AxisMathVectorUtil()
    #end
    ;
    public static function getInstance() : AxisMathVectorUtil {
        return AxisMathVectorUtil.instance;
    }

    private final noDecimalTrigTable : NoDecimalTrigTable = NoDecimalTrigTable.getInstance();
    public function calculateX(magnitude : haxe.Int64, angle : Int) : haxe.Int64 {
        return jre.lang.JavaNumber.divide(magnitude * this.noDecimalTrigTable.cos(angle), 10);
    }

    public function calculateY(magnitude : haxe.Int64, angle : Int) : haxe.Int64 {
        return jre.lang.JavaNumber.divide(magnitude * this.noDecimalTrigTable.sin(angle), 10);
    }

    public function calculateZ(magnitude : haxe.Int64, otherAngle : Int) : haxe.Int64 {
        return jre.lang.JavaNumber.divide(magnitude * this.noDecimalTrigTable.sin(otherAngle), 10);
    }

    public function new() {
    }
}

