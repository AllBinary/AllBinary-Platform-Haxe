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
class TouchFeatureFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TouchFeatureFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : TouchFeatureFactory;
    private static function get_instance() : TouchFeatureFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TouchFeatureFactory
    #else
    private static final instance : TouchFeatureFactory = new TouchFeatureFactory()
    #end
    ;
    public static function getInstance() : TouchFeatureFactory {
        return TouchFeatureFactory.instance;
    }

    public function new() {
    }

    public final TOUCH_ENABLED : TouchFeature = new TouchFeature("Touch Enabled");
    public final SHOW_SCREEN_BUTTONS : TouchFeature = new TouchFeature("Show");
    public final AUTO_HIDE_SHOW_SCREEN_BUTTONS : TouchFeature = new TouchFeature("Auto Hide (One Level)");
    public final HIDE_SCREEN_BUTTONS : TouchFeature = new TouchFeature("Hide");
}

