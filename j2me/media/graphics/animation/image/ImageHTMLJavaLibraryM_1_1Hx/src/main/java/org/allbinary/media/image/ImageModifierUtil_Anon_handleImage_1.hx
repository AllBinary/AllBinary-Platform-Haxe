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
package org.allbinary.media.image;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.allbinary.graphics.Anchor;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.microemu.device.playn.PlaynImage;
import org.microemu.device.ResourceCallbackStrings;
import playn.core.CoreCanvas;
import playn.core.CanvasImage;
import playn.core.util.Callback;
import playn.core.CoreImage;

@:allow(org.allbinary.media.image) class ImageModifierUtil_Anon_handleImage_1 extends Callback {
    public var image : Image;
    public var imageArray : haxe.ds.Vector<Image>;
    public var index : Int;
    public var image3 : CoreImage;
    public var jouter : ImageModifierUtil;
    public function new(image : Image, imageArray : haxe.ds.Vector<Image>, index : Int, image3 : CoreImage, jouter : ImageModifierUtil) {
        super();
        this.image = image;
        this.imageArray = imageArray;
        this.index = index;
        this.image3 = image3;
        this.jouter = jouter;
    }

    public override function onSuccess(resource : Any) : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        logUtil.putF(jre.lang.JavaField.text(jouter.resourceCallbackStrings.DONE) + image.getName(), this, jouter.resourceCallbackStrings.HANDLE_IMAGE);
        jouter.copy(imageArray, index, image, image3);
    }

    public override function onFailure(e : haxe.Exception) : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        logUtil.putF(Std.string(new StringMaker().append(jouter.commonStrings.EXCEPTION_LABEL).append(jouter.resourceCallbackStrings.ERROR).append(image.getName())), this, jouter.resourceCallbackStrings.HANDLE_IMAGE);
    }

}

