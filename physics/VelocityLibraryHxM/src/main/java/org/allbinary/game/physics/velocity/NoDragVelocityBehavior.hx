/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
package org.allbinary.game.physics.velocity;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class NoDragVelocityBehavior extends VelocityBehaviorBase {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new NoDragVelocityBehavior();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : NoDragVelocityBehavior;
    private static function get_instance() : NoDragVelocityBehavior { ensureJavaStaticFields(); return jvalue_instance; }
    public static var instance(get, never) : NoDragVelocityBehavior
    #else
    public static final instance : NoDragVelocityBehavior = new NoDragVelocityBehavior()
    #end
    ;
    public function new() {
        super();
    }
}

