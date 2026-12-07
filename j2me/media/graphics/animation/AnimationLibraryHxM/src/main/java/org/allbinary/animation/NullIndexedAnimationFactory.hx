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
class NullIndexedAnimationFactory implements AnimationInterfaceFactoryInterface implements ProceduralAnimationInterfaceFactoryInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_INDEXED_ANIMATION_FACTORY = new NullIndexedAnimationFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public static final NULL_INDEXED_ANIMATION_ARRAY : haxe.ds.Vector<IndexedAnimation> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    #if cpp
    private static var jvalue_NULL_INDEXED_ANIMATION_FACTORY : NullIndexedAnimationFactory;
    private static function get_NULL_INDEXED_ANIMATION_FACTORY() : NullIndexedAnimationFactory { ensureJavaStaticFields(); return jvalue_NULL_INDEXED_ANIMATION_FACTORY; }
    private static function set_NULL_INDEXED_ANIMATION_FACTORY(v : NullIndexedAnimationFactory) : NullIndexedAnimationFactory { ensureJavaStaticFields(); return jvalue_NULL_INDEXED_ANIMATION_FACTORY = v; }
    private static var NULL_INDEXED_ANIMATION_FACTORY(get, set) : NullIndexedAnimationFactory
    #else
    private static var NULL_INDEXED_ANIMATION_FACTORY : NullIndexedAnimationFactory = new NullIndexedAnimationFactory()
    #end
    ;
    private final NULL_ANIMATION : Animation = new NullIndexedAnimationInner();
    public function new() {
    }

    public static function getFactoryInstance() : NullIndexedAnimationFactory {
        return NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORY;
    }

    // throws Exception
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

