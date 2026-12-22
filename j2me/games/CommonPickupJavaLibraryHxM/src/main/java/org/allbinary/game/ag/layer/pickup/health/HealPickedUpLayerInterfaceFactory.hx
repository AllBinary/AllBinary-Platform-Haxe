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
package org.allbinary.game.ag.layer.pickup.health;

import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory;
import org.allbinary.game.layer.pickup.IconLayerFactory;
import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactory;
import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface;
import org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory;
import org.allbinary.game.layer.pickup.PickupProcessorInterface;
import org.allbinary.layer.AllBinaryLayer;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class HealPickedUpLayerInterfaceFactory extends PickedUpLayerInterfaceFactory implements PickupProcessorInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_pickedUpLayerInterfaceFactoryInterface = CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_pickedUpLayerInterfaceFactoryInterface : PickedUpLayerInterfaceFactoryInterface;
    private static function get_pickedUpLayerInterfaceFactoryInterface() : PickedUpLayerInterfaceFactoryInterface { ensureJavaStaticFields(); return jvalue_pickedUpLayerInterfaceFactoryInterface; }
    private static function set_pickedUpLayerInterfaceFactoryInterface(v : PickedUpLayerInterfaceFactoryInterface) : PickedUpLayerInterfaceFactoryInterface { ensureJavaStaticFields(); return jvalue_pickedUpLayerInterfaceFactoryInterface = v; }
    private static var pickedUpLayerInterfaceFactoryInterface(get, set) : PickedUpLayerInterfaceFactoryInterface
    #else
    private static var pickedUpLayerInterfaceFactoryInterface : PickedUpLayerInterfaceFactoryInterface = CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY
    #end
    ;
    // throws Exception
    public static function init() : Void {
        HealPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface = new HealPickedUpLayerInterfaceFactory();
    }

    private var pool : HealLayerCircularStaticPool;
    public function new() {
        super(PickedUpLayerTypeFactory.getInstance().HEAL, IconLayerFactory.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(HealthResources.getInstance().RESOURCE).getInstanceFor(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(HealthResources.getInstance().RESOURCE).getInstanceFor(0));
        this.pool = new HealLayerCircularStaticPool(new HealLayerFactory(), 1);
    }

    public function getTotal() : Int {
        return 1;
    }

    public static function getInstance() : PickedUpLayerInterfaceFactoryInterface {
        return HealPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface;
    }

    // throws Exception
    public function process(sourceLayerInterface : AllBinaryLayer) : Void {
        this.pool.visit(sourceLayerInterface);
    }

}

