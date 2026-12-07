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
package org.allbinary.input;

import org.allbinary.logic.communication.log.ForcedLogUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AllBinarySensor implements AllBinarySensorListener {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_ALLBINARY_SENSOR = new AllBinarySensor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_ALLBINARY_SENSOR : AllBinarySensor;
    private static function get_NULL_ALLBINARY_SENSOR() : AllBinarySensor { ensureJavaStaticFields(); return jvalue_NULL_ALLBINARY_SENSOR; }
    public static var NULL_ALLBINARY_SENSOR(get, never) : AllBinarySensor
    #else
    public static final NULL_ALLBINARY_SENSOR : AllBinarySensor = new AllBinarySensor()
    #end
    ;
    public final logUtil : LogUtil = LogUtil.getInstance();
    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    private static var max : Int = 100;
    public function new() {
    }

    public function init() : Void {
    }

    // throws Exception
    public function update() : Void {
    }

    public static function setMax(max : Int) : Void {
        AllBinarySensor.max = max;
    }

    public static function getMax() : Int {
        return AllBinarySensor.max;
    }

    public function getId() : Int {
        return AllBinarySensor.getMax();
    }

    public function shutdown() : Void {
        this.logUtil.putF(this.commonStrings.START, this, "shutdown");
    }

    public function onSensorChange() : Void {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
    }

}

