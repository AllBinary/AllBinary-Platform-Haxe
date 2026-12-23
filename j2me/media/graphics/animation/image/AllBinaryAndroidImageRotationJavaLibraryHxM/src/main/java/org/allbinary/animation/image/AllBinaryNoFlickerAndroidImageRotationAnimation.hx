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
package org.allbinary.animation.image;

import android.graphics.Matrix;
import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.Graphics;
import org.allbinary.math.AngleInfo;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.media.image.AndroidImageUtil;
import org.allbinary.media.image.ImageCopyUtil;
import org.allbinary.media.image.ImageModifierUtil;

class AllBinaryNoFlickerAndroidImageRotationAnimation extends ImageBaseRotationAnimation {
    private final imageModifierUtil : ImageModifierUtil;
    private final androidImageUtil : AndroidImageUtil;
    private final matrix : Matrix;
    private final halfWidth : Int;
    private final halfHeight : Int;
    @:jshort private final increment : Int;
    private final originalImage : Image;
    private final twoImages : haxe.ds.Vector<Image>;
    private var imageToShow : Image;
    private var bufferedImageIndex : Int = 0;
    public function new(originalImage : Image, image : Image, angleInfo : AngleInfo, totalAngle : Int, animationBehavior : AnimationBehavior) {
        super(image, angleInfo, totalAngle, animationBehavior);
        this.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate();
        this.androidImageUtil = AndroidImageUtil.getInstance();
        this.matrix = new Matrix();
        this.twoImages = haxe.ds.Vector.fromArrayCopy([for (index in 0...2) null]);
        this.originalImage = originalImage;
        this.halfWidth = (image.getWidth() >> 1);
        this.halfHeight = (image.getHeight() >> 1);
        this.increment = (((jre.lang.JavaNumber.toInt((this.angleInfo.getAngleIncrementInfo().getAngleIncrement()))) << 16) >> 16);
        this.imageToShow = image;
        this.twoImages[0] = image;
        this.twoImages[1] = ImageCopyUtil.getInstance().createImage(image);
    }

    public override function setBasicColorP(basicColor : BasicColor) : Void {
        var changed : Bool = false;
        if (this.getBasicColorP() == null || jre.lang.JavaObject.intValue(this.getBasicColorP()) != jre.lang.JavaObject.intValue(basicColor)) {
            this.imageModifierUtil.setColor(this.originalImage, this.imageToShow, 0, basicColor);
            changed = true;
        }
        super.setBasicColorP(basicColor);
        if (changed) {
            this.matrix.setRotate(0.0, this.halfWidth, this.halfHeight);
            this.updateImage();
        }
    }

    public override function changeBasicColor(basicColor : BasicColor) : Void {
        this.setBasicColorP(basicColor);
    }

    public override function setAlpha(alpha : Int) : Void {
        var changed : Bool = false;
        if (this.alphaP != alpha) {
            changed = true;
        }
        super.setAlpha(alpha);
        this.imageModifierUtil.setAlpha(this.originalImage, this.imageToShow, 0, this.alphaP);
        if (changed) {
            this.matrix.setRotate(0.0, this.halfWidth, this.halfHeight);
            this.updateImage();
        }
    }

    public override function nextRotation() : Void {
        super.nextRotation();
        this.matrix.setRotate(this.increment, this.halfWidth, this.halfHeight);
        this.updateImage();
    }

    public override function previousRotation() : Void {
        super.previousRotation();
        this.matrix.setRotate(-this.increment, this.halfWidth, this.halfHeight);
        this.updateImage();
    }

    private function updateImage() : Void {
        this.androidImageUtil.rotate(this.twoImages[this.bufferedImageIndex], originalImage, matrix, imageModifierUtil.paint);
        this.swap();
    }

    public override function setFrame(index : Int) : Void {
        final currentFrame : Int = this.circularIndexUtil.getIndex();
        this.circularIndexUtil.setIndex(index);
        final newFrame : Int = this.circularIndexUtil.getIndex();
        this.angleInfo.adjustAngle(newFrame);
        this.matrix.setRotate((newFrame - currentFrame) * this.increment, this.halfWidth, this.halfHeight);
        this.updateImage();
    }

    public function swap() : Void {
        this.imageToShow = this.twoImages[this.bufferedImageIndex];
        if (this.bufferedImageIndex == 0) {
            this.bufferedImageIndex = 1;
        } else {
            this.bufferedImageIndex = 0;
        }
    }

    public override function paintXY(graphics : Graphics, x : Int, y : Int) : Void {
        graphics.drawImage(this.imageToShow, x, y, this.anchor);
    }

}

