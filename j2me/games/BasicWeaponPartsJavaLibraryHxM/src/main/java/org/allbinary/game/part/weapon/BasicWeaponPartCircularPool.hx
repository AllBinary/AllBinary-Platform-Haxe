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
package org.allbinary.game.part.weapon;

import org.allbinary.game.combat.weapon.WeaponProperties;
import org.allbinary.game.score.ScoreableInterface;
import org.allbinary.graphics.RelativeRelationship;
import org.allbinary.layer.AllBinaryLayer;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasicWeaponPartCircularPool {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL = new BasicWeaponPartCircularPool();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL : BasicWeaponPartCircularPool;
    private static function get_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL() : BasicWeaponPartCircularPool { ensureJavaStaticFields(); return jvalue_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL; }
    public static var NULL_BASIC_WEAPON_PART_CIRCULAR_POOL(get, never) : BasicWeaponPartCircularPool
    #else
    public static final NULL_BASIC_WEAPON_PART_CIRCULAR_POOL : BasicWeaponPartCircularPool = new BasicWeaponPartCircularPool()
    #end
    ;
    private var basicWeaponPart : BasicWeaponPart = BasicWeaponPart.NULL_BASIC_WEAPON_PART;
    // throws Exception
    public function init(basicWeaponPartFactoryInterface : BasicWeaponPartFactoryInterface) : Void {
        this.basicWeaponPart = basicWeaponPartFactoryInterface.getInstanceFor();
    }

    // throws Exception
    // synchronized
    public function getInstanceFor(sourceLayerInterface : AllBinaryLayer, weaponProperties : WeaponProperties, scoreableInterface : ScoreableInterface, relativeRelationship : RelativeRelationship) : BasicWeaponPart {
        this.basicWeaponPart.init(sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        return this.basicWeaponPart;
    }

    public function new() {
    }
}

