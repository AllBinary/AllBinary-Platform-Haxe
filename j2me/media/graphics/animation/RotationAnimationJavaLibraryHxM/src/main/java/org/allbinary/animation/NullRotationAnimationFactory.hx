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

import org.allbinary.media.ScaleProperties;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullRotationAnimationFactory implements AnimationInterfaceFactoryInterface implements ProceduralAnimationInterfaceFactoryInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_ROTATION_ANIMATION_FACTORY = new NullRotationAnimationFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_ROTATION_ANIMATION_FACTORY : NullRotationAnimationFactory;
    private static function get_NULL_ROTATION_ANIMATION_FACTORY() : NullRotationAnimationFactory { ensureJavaStaticFields(); return jvalue_NULL_ROTATION_ANIMATION_FACTORY; }
    private static function set_NULL_ROTATION_ANIMATION_FACTORY(v : NullRotationAnimationFactory) : NullRotationAnimationFactory { ensureJavaStaticFields(); return jvalue_NULL_ROTATION_ANIMATION_FACTORY = v; }
    private static var NULL_ROTATION_ANIMATION_FACTORY(get, set) : NullRotationAnimationFactory
    #else
    private static var NULL_ROTATION_ANIMATION_FACTORY : NullRotationAnimationFactory = new NullRotationAnimationFactory()
    #end
    ;
    public final NULL_ROTATION_ANIMATION_ARRAY : haxe.ds.Vector<RotationAnimation> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    private final NULL_ANIMATION : Animation = new NullRotationAnimation2();
    public function new() {
    }

    public static function getFactoryInstance() : NullRotationAnimationFactory {
        return NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORY;
    }

    public function getInstanceFor(instanceId : Int) : Animation {
        return this.NULL_ANIMATION;
    }

    // throws Exception
    public function getInstanceAnimation(animationInterface : Animation) : Animation {
        return this.NULL_ANIMATION;
    }

    public function setInitialScale(scaleProperties : ScaleProperties) : Void {
    }

}

