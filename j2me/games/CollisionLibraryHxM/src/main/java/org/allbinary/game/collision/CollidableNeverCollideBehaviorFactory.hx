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
class CollidableNeverCollideBehaviorFactory extends CollidableBaseBehaviorFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instanceC = new CollidableNeverCollideBehaviorFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instanceC : CollidableNeverCollideBehaviorFactory;
    private static function get_instanceC() : CollidableNeverCollideBehaviorFactory { ensureJavaStaticFields(); return jvalue_instanceC; }
    private static var instanceC(get, never) : CollidableNeverCollideBehaviorFactory
    #else
    private static final instanceC : CollidableNeverCollideBehaviorFactory = new CollidableNeverCollideBehaviorFactory()
    #end
    ;
    public static function getInstance() : CollidableNeverCollideBehaviorFactory {
        return CollidableNeverCollideBehaviorFactory.instanceC;
    }

    private final instance : CollidableNeverCollideBehavior;
    public override function createBehavior() : CollidableBaseBehavior {
        return this.instance;
    }

    public function new() {
        super();
        this.instance = new CollidableNeverCollideBehavior(false);
    }
}

