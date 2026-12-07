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
package org.allbinary.logic.system.security.licensing;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class LockedResources {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new LockedResources();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : LockedResources;
    private static function get_instance() : LockedResources { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : LockedResources
    #else
    private static final instance : LockedResources = new LockedResources()
    #end
    ;
    public final LOCKED_DEMO_GAME_FEATURE_RESOURCE : String = "/locked_demo_game_feature_64_by_64.png";
    public static function getInstance() : LockedResources {
        return LockedResources.instance;
    }

    public function new() {
    }
}

