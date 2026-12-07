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
package org.allbinary.physics.movement;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class NoMovementFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new NoMovementFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : NoMovementFactory;
    private static function get_instance() : NoMovementFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : NoMovementFactory
    #else
    private static final instance : NoMovementFactory = new NoMovementFactory()
    #end
    ;
    public static function getInstance() : NoMovementFactory {
        return NoMovementFactory.instance;
    }

    private final movement : Movement = new Movement();
    public function getMovmentInstance() : Movement {
        return this.movement;
    }

    public function new() {
    }
}

