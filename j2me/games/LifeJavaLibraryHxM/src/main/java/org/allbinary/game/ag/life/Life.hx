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
package org.allbinary.game.ag.life;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class Life implements LifeInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NO_LIFE = Life.createLife();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public static function createLife() : Life {
        try {
            return new Life(0, 0);
        } catch (e : haxe.Exception) {
            throw new jre.lang.JavaException();
        }
    }

    #if cpp
    private static var jvalue_NO_LIFE : Life;
    private static function get_NO_LIFE() : Life { ensureJavaStaticFields(); return jvalue_NO_LIFE; }
    public static var NO_LIFE(get, never) : Life
    #else
    public static final NO_LIFE : Life = Life.createLife()
    #end
    ;
    @:jshort private var lives : Int;
    @:jshort private var startLives : Int;
    @:jshort private var maxlives : Int;
    public function new(lives : Int, maxlives : Int) {
        this.maxlives = maxlives;
        if (lives > this.maxlives) {
            throw new jre.lang.JavaException("To Many Lives");
        }
        this.lives = lives;
        this.startLives = lives;
    }

    public function get() : Int {
        return this.lives;
    }

    public function set(lives : Int) : Void {
        this.lives = lives;
    }

    public function reset() : Void {
        this.lives = this.startLives;
    }

    public function add(lives : Int) : Void {
        if (!this.reachedLimit()) {
            if (this.lives + lives <= this.getMaxlives()) {
                this.lives = ((((this.lives + lives)) << 16) >> 16);
            } else {
                this.lives = this.getMaxlives();
            }
        }
    }

    public function isAlive() : Bool {
        if (this.lives <= 0) {
            return false;
        } else {
            return true;
        }
    }

    public function getMaxlives() : Int {
        return this.maxlives;
    }

    private function reachedLimit() : Bool {
        if (this.lives > this.maxlives || this.lives < 0) {
            return true;
        } else {
            return false;
        }
    }

    public function deaths(lives : Int) : Void {
        if (!this.reachedLimit()) {
            if (this.lives - lives >= 0) {
                this.lives = ((((this.lives - lives)) << 16) >> 16);
            } else {
                this.lives = 0;
            }
        }
    }

    public function getStartLives() : Int {
        return this.startLives;
    }

    public function setStartLives(startLives : Int) : Void {
        this.startLives = startLives;
    }

}

