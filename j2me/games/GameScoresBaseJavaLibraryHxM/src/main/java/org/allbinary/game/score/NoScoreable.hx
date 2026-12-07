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
package org.allbinary.game.score;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class NoScoreable extends Scoreable {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new NoScoreable();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : NoScoreable;
    private static function get_SINGLETON() : NoScoreable { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : NoScoreable
    #else
    private static final SINGLETON : NoScoreable = new NoScoreable()
    #end
    ;
    public static function getInstance() : NoScoreable {
        return NoScoreable.SINGLETON;
    }

    public function new() {
        super(0);
    }

    public override function addPoints(points : Int) : Void {
    }

    public override function removePoints(points : Int) : Void {
    }

}

