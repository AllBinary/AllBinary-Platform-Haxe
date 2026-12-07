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
package org.allbinary.game.configuration.feature;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class SensorFeatureFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new SensorFeatureFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : SensorFeatureFactory;
    private static function get_instance() : SensorFeatureFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : SensorFeatureFactory
    #else
    private static final instance : SensorFeatureFactory = new SensorFeatureFactory()
    #end
    ;
    public static function getInstance() : SensorFeatureFactory {
        return SensorFeatureFactory.instance;
    }

    public function new() {
    }

    public final NO_ORIENTATION : SensorFeature = new SensorFeature("No Orientation");
    public final ORIENTATION_SENSORS : SensorFeature = new SensorFeature("Orientation Sensors");
    public final SIMULATED_ORIENTATION_SENSORS : SensorFeature = new SensorFeature("Simulated Orientation Sensors");
    public final YAW : SensorFeature = new SensorFeature("Yaw");
    public final YAW_MINUS_RIGHT_PLUS_LEFT : SensorFeature = new SensorFeature("Yaw -Right +Left");
    public final YAW_MINUS_LEFT_PLUS_RIGHT : SensorFeature = new SensorFeature("Yaw -Left +Right ");
    public final PITCH : SensorFeature = new SensorFeature("Pitch");
    public final ROLL : SensorFeature = new SensorFeature("Roll");
}

