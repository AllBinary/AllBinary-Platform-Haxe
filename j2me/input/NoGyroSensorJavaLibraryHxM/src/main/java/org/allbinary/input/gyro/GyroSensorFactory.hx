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
package org.allbinary.input.gyro;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GyroSensorFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_allBinaryGyroSensor = AllBinaryOrientationSensor.NULL_ALLBINARY_ORIENTATION_SENSOR;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_allBinaryGyroSensor : AllBinaryOrientationSensor;
    private static function get_allBinaryGyroSensor() : AllBinaryOrientationSensor { ensureJavaStaticFields(); return jvalue_allBinaryGyroSensor; }
    private static function set_allBinaryGyroSensor(v : AllBinaryOrientationSensor) : AllBinaryOrientationSensor { ensureJavaStaticFields(); return jvalue_allBinaryGyroSensor = v; }
    private static var allBinaryGyroSensor(get, set) : AllBinaryOrientationSensor
    #else
    private static var allBinaryGyroSensor : AllBinaryOrientationSensor = AllBinaryOrientationSensor.NULL_ALLBINARY_ORIENTATION_SENSOR
    #end
    ;
    // throws Exception
    public static function init() : Void {
        GyroSensorFactory.allBinaryGyroSensor = new NoGyroSensor();
    }

    public static function getInstance() : AllBinaryOrientationSensor {
        return GyroSensorFactory.allBinaryGyroSensor;
    }

    public function new() {
    }
}

