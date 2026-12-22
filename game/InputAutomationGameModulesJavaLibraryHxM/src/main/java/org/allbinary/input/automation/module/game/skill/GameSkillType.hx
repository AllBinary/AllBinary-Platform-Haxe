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
package org.allbinary.input.automation.module.game.skill;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameSkillType {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_MANA = new GameSkillType("Mana");
            jvalue_REPLENISH = new GameSkillType("Replenish");
            jvalue_TIMED = new GameSkillType("Timed");
            jvalue_ATTACK = new GameSkillType("Attack");
            jvalue_TRANSPORT = new GameSkillType("Transport");
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_MANA : GameSkillType;
    private static function get_MANA() : GameSkillType { ensureJavaStaticFields(); return jvalue_MANA; }
    private static function set_MANA(v : GameSkillType) : GameSkillType { ensureJavaStaticFields(); return jvalue_MANA = v; }
    public static var MANA(get, set) : GameSkillType
    #else
    public static var MANA : GameSkillType = new GameSkillType("Mana")
    #end
    ;
    #if cpp
    private static var jvalue_REPLENISH : GameSkillType;
    private static function get_REPLENISH() : GameSkillType { ensureJavaStaticFields(); return jvalue_REPLENISH; }
    private static function set_REPLENISH(v : GameSkillType) : GameSkillType { ensureJavaStaticFields(); return jvalue_REPLENISH = v; }
    public static var REPLENISH(get, set) : GameSkillType
    #else
    public static var REPLENISH : GameSkillType = new GameSkillType("Replenish")
    #end
    ;
    #if cpp
    private static var jvalue_TIMED : GameSkillType;
    private static function get_TIMED() : GameSkillType { ensureJavaStaticFields(); return jvalue_TIMED; }
    private static function set_TIMED(v : GameSkillType) : GameSkillType { ensureJavaStaticFields(); return jvalue_TIMED = v; }
    public static var TIMED(get, set) : GameSkillType
    #else
    public static var TIMED : GameSkillType = new GameSkillType("Timed")
    #end
    ;
    #if cpp
    private static var jvalue_ATTACK : GameSkillType;
    private static function get_ATTACK() : GameSkillType { ensureJavaStaticFields(); return jvalue_ATTACK; }
    private static function set_ATTACK(v : GameSkillType) : GameSkillType { ensureJavaStaticFields(); return jvalue_ATTACK = v; }
    public static var ATTACK(get, set) : GameSkillType
    #else
    public static var ATTACK : GameSkillType = new GameSkillType("Attack")
    #end
    ;
    #if cpp
    private static var jvalue_TRANSPORT : GameSkillType;
    private static function get_TRANSPORT() : GameSkillType { ensureJavaStaticFields(); return jvalue_TRANSPORT; }
    private static function set_TRANSPORT(v : GameSkillType) : GameSkillType { ensureJavaStaticFields(); return jvalue_TRANSPORT = v; }
    public static var TRANSPORT(get, set) : GameSkillType
    #else
    public static var TRANSPORT : GameSkillType = new GameSkillType("Transport")
    #end
    ;
    private final SPELL_GAME_SKILL_TYPE : String = "SpellGameSkillType: ";
    private var name : String = null;
    public function new(name : String) {
        this.setName(name);
    }

    public function getName() : String {
        return this.name;
    }

    public function setName(name : String) : Void {
        this.name = name;
    }

    public function toString() : String {
        return this.SPELL_GAME_SKILL_TYPE + this.getName();
    }

}

