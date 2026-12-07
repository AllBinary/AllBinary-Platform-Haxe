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
package org.allbinary.input.motion.gesture.configuration;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class MotionGestureConfigurationFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_config = new MotionGestureConfiguration();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_config : MotionGestureConfiguration;
    private static function get_config() : MotionGestureConfiguration { ensureJavaStaticFields(); return jvalue_config; }
    private static function set_config(v : MotionGestureConfiguration) : MotionGestureConfiguration { ensureJavaStaticFields(); return jvalue_config = v; }
    private static var config(get, set) : MotionGestureConfiguration
    #else
    private static var config : MotionGestureConfiguration = new MotionGestureConfiguration()
    #end
    ;
    public function new() {
    }

    public static function getInstance() : MotionGestureConfiguration {
        return MotionGestureConfigurationFactory.config;
    }

}

