/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
package org.allbinary.animation.image;

import javax.microedition.khronos.opengles.GL;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.IndexedAnimation;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.animation.RotationAnimation;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.math.AngleFactory;
import org.allbinary.math.AngleInfo;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.media.ScaleProperties;
import org.allbinary.util.CircularIndexUtil;

@:allow(org.allbinary.animation.image) class LIRA_ActualRotationAnimation_1e0o64j extends RotationAnimation {
    public var jouter : LazyImageRotationAnimation;
    private var animationBehavior : AnimationBehavior;
    private final lazyImageRotationAnimation : LazyImageRotationAnimation;
    private var index : Int = 0;
    public function new(jouter : LazyImageRotationAnimation, lazyImageRotationAnimation : LazyImageRotationAnimation, animationBehavior : AnimationBehavior) {
        super(AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), animationBehavior);
        this.jouter = jouter;
        this.animationBehavior = animationBehavior;
        this.lazyImageRotationAnimation = lazyImageRotationAnimation;
    }

    public override function setFrame(index : Int) : Void {
        this.index = index;
    }

    public override function getFrame() : Int {
        return this.index;
    }

    public override function paintXY(graphics : Graphics, x : Int, y : Int) : Void {
        try {
            ImageCacheFactory.getInstance().insertFirst(this.jouter);
            this.lazyImageRotationAnimation.animation = this.lazyImageRotationAnimation.NULL_INDEX_ANIMATION;
        } catch (e : haxe.Exception) {
            final logUtil : LogUtil = LogUtil.getInstance();
            logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
    }

    public override function paintThreedXYZ(graphics : Graphics, x : Int, y : Int, z : Int) : Void {
        try {
            ImageCacheFactory.getInstance().insertFirst(this.jouter);
            this.lazyImageRotationAnimation.animation = this.lazyImageRotationAnimation.NULL_INDEX_ANIMATION;
        } catch (e : haxe.Exception) {
            final logUtil : LogUtil = LogUtil.getInstance();
            logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
    }

}

