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
package org.allbinary.game.midlet;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class LicenseLoadingTypeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new LicenseLoadingTypeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : LicenseLoadingTypeFactory;
    private static function get_instance() : LicenseLoadingTypeFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : LicenseLoadingTypeFactory
    #else
    private static final instance : LicenseLoadingTypeFactory = new LicenseLoadingTypeFactory()
    #end
    ;
    public static function getIntance() : LicenseLoadingTypeFactory {
        return LicenseLoadingTypeFactory.instance;
    }

    public final INITIAL_LOADING : LicenseLoadingType = new LicenseLoadingType("Initial Loading");
    public final GAME_START : LicenseLoadingType = new LicenseLoadingType("Game Start");
    public final LOGIN : LicenseLoadingType = new LicenseLoadingType("Login");
    public final OTHER : LicenseLoadingType = new LicenseLoadingType("Other/Usually The First Non Demo Level");
    public function new() {
    }
}

