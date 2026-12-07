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
package org.allbinary.game.init;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasicBuildGameInitializerFactory implements GameInitializationInterfaceFactoryInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY = new BasicBuildGameInitializerFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY : BasicBuildGameInitializerFactory;
    private static function get_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY() : BasicBuildGameInitializerFactory { ensureJavaStaticFields(); return jvalue_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY; }
    private static function set_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY(v : BasicBuildGameInitializerFactory) : BasicBuildGameInitializerFactory { ensureJavaStaticFields(); return jvalue_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY = v; }
    public static var NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY(get, set) : BasicBuildGameInitializerFactory
    #else
    public static var NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY : BasicBuildGameInitializerFactory = new BasicBuildGameInitializerFactory()
    #end
    ;
    public function getInstanceFor() : GameInitializationInterface {
        return BaseGameInitialization.NULL_BASE_GAME_INITIALIZATION;
    }

    public function new() {
    }
}

