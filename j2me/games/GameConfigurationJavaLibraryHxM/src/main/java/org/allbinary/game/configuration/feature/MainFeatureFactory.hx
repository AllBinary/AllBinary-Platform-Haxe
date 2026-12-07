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
class MainFeatureFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new MainFeatureFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : MainFeatureFactory;
    private static function get_instance() : MainFeatureFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : MainFeatureFactory
    #else
    private static final instance : MainFeatureFactory = new MainFeatureFactory()
    #end
    ;
    public static function getInstance() : MainFeatureFactory {
        return MainFeatureFactory.instance;
    }

    public final FULL_SCREEN : Feature = new Feature("Full Screen");
    public final TITLE_BAR : Feature = new Feature("Title Bar");
    public final STATIC : Feature = new Feature("Static Dependent Feature");
    public final LOAD_ONDEMAND : Feature = new Feature("Load OnDemand");
    public final LOAD_ALL : Feature = new Feature("Load All");
    public function new() {
    }
}

