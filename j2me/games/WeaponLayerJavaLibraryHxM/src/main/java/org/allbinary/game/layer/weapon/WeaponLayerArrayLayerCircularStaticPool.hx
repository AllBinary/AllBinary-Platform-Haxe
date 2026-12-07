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
package org.allbinary.game.layer.weapon;

import org.allbinary.util.CircularIndexUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class WeaponLayerArrayLayerCircularStaticPool {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new WeaponLayerArrayLayerCircularStaticPool();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : WeaponLayerArrayLayerCircularStaticPool;
    private static function get_instance() : WeaponLayerArrayLayerCircularStaticPool { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : WeaponLayerArrayLayerCircularStaticPool
    #else
    private static final instance : WeaponLayerArrayLayerCircularStaticPool = new WeaponLayerArrayLayerCircularStaticPool()
    #end
    ;
    public static function getInstance() : WeaponLayerArrayLayerCircularStaticPool {
        return WeaponLayerArrayLayerCircularStaticPool.instance;
    }

    private final MAX : Int = 5;
    private var circularIndexUtil : CircularIndexUtil;
    private var WEAPONLAYER_ARRAY : haxe.ds.Vector<haxe.ds.Vector<WeaponLayer>>;
    private var TWO_WEAPONLAYER_ARRAY : haxe.ds.Vector<haxe.ds.Vector<WeaponLayer>>;
    private var THREE_WEAPONLAYER_ARRAY : haxe.ds.Vector<haxe.ds.Vector<WeaponLayer>>;
    public function init() : Void {
        for (index in 0...this.MAX) {
            this.WEAPONLAYER_ARRAY[index] = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) null]);
            this.TWO_WEAPONLAYER_ARRAY[index] = haxe.ds.Vector.fromArrayCopy([for (index in 0...2) null]);
            this.THREE_WEAPONLAYER_ARRAY[index] = haxe.ds.Vector.fromArrayCopy([for (index in 0...3) null]);
        }
        // this.WEAPONLAYER_ARRAY = WEAPONLAYER_ARRAY; (assigns the value to itself)
        // this.TWO_WEAPONLAYER_ARRAY = TWO_WEAPONLAYER_ARRAY; (assigns the value to itself)
        // this.THREE_WEAPONLAYER_ARRAY = THREE_WEAPONLAYER_ARRAY; (assigns the value to itself)
    }

    private function getWeaponLayerArrays(size : Int) : haxe.ds.Vector<haxe.ds.Vector<WeaponLayer>> {
        if (size == 1) {
            return this.WEAPONLAYER_ARRAY;
        } else if (size == 2) {
            return this.TWO_WEAPONLAYER_ARRAY;
        } else if (size == 3) {
            return this.THREE_WEAPONLAYER_ARRAY;
        }
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function getInstanceArray(size : Int) : haxe.ds.Vector<WeaponLayer> {
        final weaponLayerArray : haxe.ds.Vector<WeaponLayer> = this.getWeaponLayerArrays(size)[this.circularIndexUtil.getIndex()];
        this.circularIndexUtil.next();
        return weaponLayerArray;
    }

    public function new() {
        this.circularIndexUtil = CircularIndexUtil.createInstance(this.MAX);
        this.WEAPONLAYER_ARRAY = new haxe.ds.Vector<haxe.ds.Vector<WeaponLayer>>(this.MAX * 2);
        this.TWO_WEAPONLAYER_ARRAY = new haxe.ds.Vector<haxe.ds.Vector<WeaponLayer>>(this.MAX);
        this.THREE_WEAPONLAYER_ARRAY = new haxe.ds.Vector<haxe.ds.Vector<WeaponLayer>>(this.MAX);
    }
}

