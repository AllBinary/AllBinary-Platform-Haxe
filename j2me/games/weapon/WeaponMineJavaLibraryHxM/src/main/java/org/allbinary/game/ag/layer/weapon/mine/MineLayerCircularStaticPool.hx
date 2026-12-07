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
package org.allbinary.game.ag.layer.weapon.mine;

import org.allbinary.game.layer.weapon.WeaponLayerCircularPool;
import org.allbinary.view.ViewPositionFactoryInterface;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class MineLayerCircularStaticPool {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_WEAPON_LAYER_CIRCULAR_STATIC_POOL = new WeaponLayerCircularPool();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_WEAPON_LAYER_CIRCULAR_STATIC_POOL : WeaponLayerCircularPool;
    private static function get_WEAPON_LAYER_CIRCULAR_STATIC_POOL() : WeaponLayerCircularPool { ensureJavaStaticFields(); return jvalue_WEAPON_LAYER_CIRCULAR_STATIC_POOL; }
    private static function set_WEAPON_LAYER_CIRCULAR_STATIC_POOL(v : WeaponLayerCircularPool) : WeaponLayerCircularPool { ensureJavaStaticFields(); return jvalue_WEAPON_LAYER_CIRCULAR_STATIC_POOL = v; }
    private static var WEAPON_LAYER_CIRCULAR_STATIC_POOL(get, set) : WeaponLayerCircularPool
    #else
    private static var WEAPON_LAYER_CIRCULAR_STATIC_POOL : WeaponLayerCircularPool = new WeaponLayerCircularPool()
    #end
    ;
    // throws Exception
    public static function init(viewPositionFactoryInterface : ViewPositionFactoryInterface) : Void {
        MineCountedPickedUpLayerInterfaceFactory.init();
        MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL.initAllBinaryLayerCircularPool(new MineLayerFactory(viewPositionFactoryInterface), 20);
    }

    public static function getInstance() : WeaponLayerCircularPool {
        return MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL;
    }

    public function new() {
    }
}

