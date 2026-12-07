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
package org.allbinary.game.configuration;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameSpeed {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GameSpeed();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GameSpeed;
    private static function get_instance() : GameSpeed { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GameSpeed
    #else
    private static final instance : GameSpeed = new GameSpeed()
    #end
    ;
    public function getSpeed() : Int {
        var speedGameConfiguration : GameConfiguration = GameConfigurationCentral.getInstance().SPEED;
        return (jre.lang.JavaObject.intValue(speedGameConfiguration.getMaxValue()) - jre.lang.JavaObject.intValue(speedGameConfiguration.getValue()) + 1);
    }

    public function getDelay() : Int {
        var speedGameConfiguration : GameConfiguration = GameConfigurationCentral.getInstance().SPEED;
        return 19 * (jre.lang.JavaObject.intValue(speedGameConfiguration.getMaxValue()) - jre.lang.JavaObject.intValue(speedGameConfiguration.getValue()));
    }

    public static function getInstance() : GameSpeed {
        return GameSpeed.instance;
    }

    public function new() {
    }
}

