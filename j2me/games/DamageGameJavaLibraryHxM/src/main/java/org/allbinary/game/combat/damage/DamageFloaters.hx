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

import org.allbinary.graphics.paint.Paintable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class DamageFloaters extends Paintable {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new DamageFloaters();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : DamageFloaters;
    private static function get_SINGLETON() : DamageFloaters { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : DamageFloaters
    #else
    private static final SINGLETON : DamageFloaters = new DamageFloaters()
    #end
    ;
    public static function getInstance() : DamageFloaters {
        return DamageFloaters.SINGLETON;
    }

    public function add(damage : Int) : Void {
    }

    public function new() {
        super();
    }
}

