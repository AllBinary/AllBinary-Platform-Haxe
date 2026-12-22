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

import org.allbinary.logic.math.SmallIntegerSingletonFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class Scoreable implements ScoreableInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_ID = SmallIntegerSingletonFactory.getInstance().getAt(3);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_ID : Null<Int>;
    private static function get_ID() : Null<Int> { ensureJavaStaticFields(); return jvalue_ID; }
    private static function set_ID(v : Null<Int>) : Null<Int> { ensureJavaStaticFields(); return jvalue_ID = v; }
    public static var ID(get, set) : Null<Int>
    #else
    public static var ID : Null<Int> = SmallIntegerSingletonFactory.getInstance().getAt(3)
    #end
    ;
    private var points : Int;
    public function new(points : Int) {
        this.points = points;
    }

    public function addPoints(points : Int) : Void {
        this.points += points;
    }

    public function removePoints(points : Int) : Void {
        this.points -= points;
    }

    public function setPoints(points : Int) : Void {
        this.points = points;
    }

    public function getPoints() : Int {
        return this.points;
    }

}

