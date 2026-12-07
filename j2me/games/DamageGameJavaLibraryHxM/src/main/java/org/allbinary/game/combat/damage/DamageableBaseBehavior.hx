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
package org.allbinary.game.combat.damage;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class DamageableBaseBehavior implements DamageableInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new DamageableBaseBehavior();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : DamageableBaseBehavior;
    private static function get_instance() : DamageableBaseBehavior { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : DamageableBaseBehavior
    #else
    private static final instance : DamageableBaseBehavior = new DamageableBaseBehavior()
    #end
    ;
    public static function getInstance() : DamageableBaseBehavior {
        return DamageableBaseBehavior.instance;
    }

    public function getName() : String {
        return std.Type.getClassName(std.Type.getClass(this));
    }

    // throws Exception
    public function damage(damage : Int, damageType : Int) : Void {
    }

    // throws Exception
    public function getDamage(damageType : Int) : Int {
        return 6000;
    }

    public function new() {
    }
}

