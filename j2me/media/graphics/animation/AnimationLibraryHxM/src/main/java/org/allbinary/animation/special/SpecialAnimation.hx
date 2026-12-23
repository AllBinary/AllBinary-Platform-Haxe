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
package org.allbinary.animation.special;

import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.IndexedAnimation;
import org.allbinary.animation.IndexedAnimationBehavior;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class SpecialAnimation extends IndexedAnimation implements SpecialAnimationInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_SPECIAL_ANIMATION = new SpecialAnimation(new IndexedAnimationBehavior(1, 250));
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_SPECIAL_ANIMATION : SpecialAnimation;
    private static function get_NULL_SPECIAL_ANIMATION() : SpecialAnimation { ensureJavaStaticFields(); return jvalue_NULL_SPECIAL_ANIMATION; }
    private static var NULL_SPECIAL_ANIMATION(get, never) : SpecialAnimation
    #else
    private static final NULL_SPECIAL_ANIMATION : SpecialAnimation = new SpecialAnimation(new IndexedAnimationBehavior(1, 250))
    #end
    ;
    public static function getInstance() : SpecialAnimation {
        return SpecialAnimation.NULL_SPECIAL_ANIMATION;
    }

    public function new(animationBehavior : AnimationBehavior) {
        super(animationBehavior);
    }

    public override function nextFrame() : Void {
        final indexedAnimationBehavior : IndexedAnimationBehavior = ((cast this.animationBehaviorP : IndexedAnimationBehavior));
        jre.lang.JavaField.op(indexedAnimationBehavior.loopIndex++);
    }

    public function setLastFrame() : Void {
    }

    public function isComplete() : Bool {
        return false;
    }

    public function open() : Void {
    }

    public function close() : Void {
    }

    public function process() : Void {
    }

}

