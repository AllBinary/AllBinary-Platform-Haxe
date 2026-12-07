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
package org.allbinary.animation;

import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.media.ScaleProperties;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullSpecialAnimationFactory implements AnimationInterfaceFactoryInterface implements ProceduralAnimationInterfaceFactoryInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_SPECIAL_ANIMATION_FACTORY = new NullSpecialAnimationFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_SPECIAL_ANIMATION_FACTORY : NullSpecialAnimationFactory;
    private static function get_NULL_SPECIAL_ANIMATION_FACTORY() : NullSpecialAnimationFactory { ensureJavaStaticFields(); return jvalue_NULL_SPECIAL_ANIMATION_FACTORY; }
    private static function set_NULL_SPECIAL_ANIMATION_FACTORY(v : NullSpecialAnimationFactory) : NullSpecialAnimationFactory { ensureJavaStaticFields(); return jvalue_NULL_SPECIAL_ANIMATION_FACTORY = v; }
    private static var NULL_SPECIAL_ANIMATION_FACTORY(get, set) : NullSpecialAnimationFactory
    #else
    private static var NULL_SPECIAL_ANIMATION_FACTORY : NullSpecialAnimationFactory = new NullSpecialAnimationFactory()
    #end
    ;
    public function new() {
    }

    public static function getFactoryInstance() : NullSpecialAnimationFactory {
        return NullSpecialAnimationFactory.NULL_SPECIAL_ANIMATION_FACTORY;
    }

    // throws Exception
    public function getInstanceFor(instanceId : Int) : Animation {
        return SpecialAnimation.getInstance();
    }

    // throws Exception
    public function getInstanceAnimation(animationInterface : Animation) : Animation {
        return SpecialAnimation.getInstance();
    }

    public function setInitialScale(scaleProperties : ScaleProperties) : Void {
    }

}

