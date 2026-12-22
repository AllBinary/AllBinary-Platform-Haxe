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


#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasicDecimal {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_ZERO_BIGDECIMAL = new BasicDecimal(0);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_ZERO_BIGDECIMAL : BasicDecimal;
    private static function get_ZERO_BIGDECIMAL() : BasicDecimal { ensureJavaStaticFields(); return jvalue_ZERO_BIGDECIMAL; }
    public static var ZERO_BIGDECIMAL(get, never) : BasicDecimal
    #else
    public static final ZERO_BIGDECIMAL : BasicDecimal = new BasicDecimal(0)
    #end
    ;
    public static function createBigDecimal(bigDecimal : BasicDecimal) : BasicDecimal {
        return new BasicDecimal(bigDecimal.getUnscaled());
    }

    private var units : haxe.Int64;
    public function new(units : haxe.Int64) {
        this.units = units;
        this.updateScaled();
    }

    public function setint(value : Int) : Void {
        this.units = haxe.Int64.ofInt(value);
        this.updateScaled();
    }

    public function setlong(value : haxe.Int64) : Void {
        this.units = value;
        this.updateScaled();
    }

    public function set(bigDecimal : BasicDecimal) : Void {
        this.units = bigDecimal.getUnscaled();
        this.updateScaled();
    }

    public function addint(value : Int) : Void {
        this.units = this.units + haxe.Int64.ofInt(value);
        this.updateScaled();
    }

    public function addlong(value : haxe.Int64) : Void {
        this.units = this.units + value;
        this.updateScaled();
    }

    public function add(bigDecimal : BasicDecimal) : Void {
        this.units = this.units + bigDecimal.getUnscaled();
        this.updateScaled();
    }

    public function subtractint(value : Int) : Void {
        this.units = this.units - haxe.Int64.ofInt(value);
        this.updateScaled();
    }

    public function subtractlong(value : haxe.Int64) : Void {
        this.units = this.units - value;
        this.updateScaled();
    }

    public function subtract(bigDecimal : BasicDecimal) : Void {
        this.units = this.units - bigDecimal.getUnscaled();
        this.updateScaled();
    }

    public function multiplyint(value : Int) : Void {
        this.units = this.units * haxe.Int64.ofInt(value);
        this.updateScaled();
    }

    public function multiplylong(value : haxe.Int64) : Void {
        this.units = this.units * value;
        this.updateScaled();
    }

    public function multiply(bigDecimal : BasicDecimal) : Void {
        this.units = this.units * bigDecimal.getUnscaled();
        this.updateScaled();
    }

    public function divideint(value : Int) : Void {
        this.units = jre.lang.JavaMath.ldiv(this.units, haxe.Int64.ofInt(value));
        this.updateScaled();
    }

    public function dividelong(value : haxe.Int64) : Void {
        this.units = jre.lang.JavaMath.ldiv(this.units, value);
        this.updateScaled();
    }

    public function divide(bigDecimal : BasicDecimal) : Void {
        this.units = jre.lang.JavaMath.ldiv(this.units, bigDecimal.getUnscaled());
        this.updateScaled();
    }

    public function getUnscaled() : haxe.Int64 {
        return this.units;
    }

    private var scaled : Int = 0;
    private function updateScaled() : Void {
        this.scaled = ((jre.lang.JavaMath.ldiv(this.units, haxe.Int64.ofInt(this.factorValue)))).low;
    }

    public function getScaled() : Int {
        return this.scaled;
    }

    public function toString() : String {
        return Std.string(this.units);
    }

    private final factor : Int = ScaleFactorFactory.getInstance().DEFAULT_SCALE_FACTOR;
    private final factorValue : Int = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
    public function getScaledFactor() : Int {
        return this.factor;
    }

    public function getScaledFactorValue() : Int {
        return this.factorValue;
    }

}

