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
package org.allbinary.game.physics.acceleration;

import org.allbinary.game.physics.velocity.BasicVelocityProperties;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GravityUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GravityUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GravityUtil;
    private static function get_instance() : GravityUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GravityUtil
    #else
    private static final instance : GravityUtil = new GravityUtil()
    #end
    ;
    public static function getInstance() : GravityUtil {
        return GravityUtil.instance;
    }

    public final GAME_GRAVITY_VELOCITY : Int = 1800;
    public final MAX_GAME_VELOCITY : Int = 18000;
    public function process(velocityProperties : BasicVelocityProperties, customGravity : Int) : Void {
        velocityProperties.getVelocityYBasicDecimalP().addint(customGravity);
    }

    public function new() {
    }
}

