/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

import org.allbinary.animation.Animation;
import org.allbinary.layer.AllBinaryLayer;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PickedUpLayerInterfaceFactoryBase implements PickedUpLayerInterfaceFactoryInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_PICKED_UP_LAYER_FACTORY_BASE = new PickedUpLayerInterfaceFactoryBase();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_PICKED_UP_LAYER_FACTORY_BASE : PickedUpLayerInterfaceFactoryBase;
    private static function get_NULL_PICKED_UP_LAYER_FACTORY_BASE() : PickedUpLayerInterfaceFactoryBase { ensureJavaStaticFields(); return jvalue_NULL_PICKED_UP_LAYER_FACTORY_BASE; }
    public static var NULL_PICKED_UP_LAYER_FACTORY_BASE(get, never) : PickedUpLayerInterfaceFactoryBase
    #else
    public static final NULL_PICKED_UP_LAYER_FACTORY_BASE : PickedUpLayerInterfaceFactoryBase = new PickedUpLayerInterfaceFactoryBase()
    #end
    ;
    public function getIconLayer() : AllBinaryLayer {
        throw new jre.lang.JavaException();
    }

    public function getAnimationInterface() : Animation {
        throw new jre.lang.JavaException();
    }

    public function getPickedUpLayerType() : PickedUpLayerType {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

