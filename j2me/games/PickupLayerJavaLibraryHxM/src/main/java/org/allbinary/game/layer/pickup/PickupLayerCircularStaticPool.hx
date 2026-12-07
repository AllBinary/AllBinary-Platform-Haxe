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
package org.allbinary.game.layer.pickup;

import org.allbinary.layer.AllBinaryLayerCircularPool;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PickupLayerCircularStaticPool extends AllBinaryLayerCircularPool {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new PickupLayerCircularStaticPool();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : PickupLayerCircularStaticPool;
    private static function get_SINGLETON() : PickupLayerCircularStaticPool { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static function set_SINGLETON(v : PickupLayerCircularStaticPool) : PickupLayerCircularStaticPool { ensureJavaStaticFields(); return jvalue_SINGLETON = v; }
    private static var SINGLETON(get, set) : PickupLayerCircularStaticPool
    #else
    private static var SINGLETON : PickupLayerCircularStaticPool = new PickupLayerCircularStaticPool()
    #end
    ;
    public function new() {
        super();
    }

    public static function getInstance() : PickupLayerCircularStaticPool {
        return PickupLayerCircularStaticPool.SINGLETON;
    }

    // throws Exception
    public function getInstanceXYZ(pickedUpLayerInterfaceFactoryInterface : PickedUpLayerInterfaceFactoryInterface, x : Int, y : Int, z : Int) : PickedUpLayerInterface {
        final pickupLayer : PickupLayer = (cast this.getNextInstance() : PickupLayer);
        pickupLayer.initXYZ(x, y, z);
        pickupLayer.init(pickedUpLayerInterfaceFactoryInterface, pickedUpLayerInterfaceFactoryInterface.getAnimationInterface());
        return pickupLayer;
    }

}

