/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
package org.allbinary.game.layer.unit;

import org.allbinary.game.layer.resources.BasicGameResources;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class DecalAnimationInterfaceFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new DecalAnimationInterfaceFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : DecalAnimationInterfaceFactory;
    private static function get_instance() : DecalAnimationInterfaceFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : DecalAnimationInterfaceFactory
    #else
    private static final instance : DecalAnimationInterfaceFactory = new DecalAnimationInterfaceFactory()
    #end
    ;
    public static function getInstance() : DecalAnimationInterfaceFactory {
        return DecalAnimationInterfaceFactory.instance;
    }

    // throws Exception
    public function getAnimationFactory(basicGameResources : BasicGameResources, basicColor : BasicColor) : AnimationInterfaceFactoryInterface {
        var animationInterfaceFactoryInterface : AnimationInterfaceFactoryInterface = null;
        if (basicColor == BasicColorFactory.getInstance().RED) {
            animationInterfaceFactoryInterface = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(basicGameResources.RESOURCE);
        } else {
            animationInterfaceFactoryInterface = NullRotationAnimationFactory.getFactoryInstance();
        }
        return animationInterfaceFactoryInterface;
    }

    public function new() {
    }
}

