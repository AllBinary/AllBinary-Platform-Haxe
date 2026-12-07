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
package org.allbinary.game.collision;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class CollisionTypeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new CollisionTypeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : CollisionTypeFactory;
    private static function get_SINGLETON() : CollisionTypeFactory { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static function set_SINGLETON(v : CollisionTypeFactory) : CollisionTypeFactory { ensureJavaStaticFields(); return jvalue_SINGLETON = v; }
    private static var SINGLETON(get, set) : CollisionTypeFactory
    #else
    private static var SINGLETON : CollisionTypeFactory = new CollisionTypeFactory()
    #end
    ;
    public var NONE : CollisionType = new CollisionType("None");
    public var DAMAGE : CollisionType = new CollisionType("Damage");
    public var PICKUP : CollisionType = new CollisionType("Pickup");
    public var COLLISION : CollisionType = new CollisionType("Collision");
    public static function getInstance() : CollisionTypeFactory {
        return CollisionTypeFactory.SINGLETON;
    }

    public function new() {
    }
}

