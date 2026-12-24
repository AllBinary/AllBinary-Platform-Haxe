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
import playn.core.Callback;
import playn.core.CoreCanvas;
import playn.core.CoreImage;
import playn.core.ImageImpl;
import playn.html.HTMLPlaynUtil;

@:allow(org.allbinary.media.image) class ImageModifierUtil_ImageCopyCallback implements Callback {
    public var jouter : ImageModifierUtil;
    private final imageModifierUtil : ImageModifierUtil;
    private final imageArray : haxe.ds.Vector<Image>;
    private final index : Int;
    private final image : Image;
    private final image3 : CoreImage;
    public function new(jouter : ImageModifierUtil, imageModifierUtil : ImageModifierUtil, imageArray : haxe.ds.Vector<Image>, index : Int, image : Image, image3 : CoreImage) {
        this.jouter = jouter;
        this.imageModifierUtil = imageModifierUtil;
        this.imageArray = imageArray;
        this.index = index;
        this.image = image;
        this.image3 = image3;
    }

    public function onSuccess(resource : Any) : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        final resourceCallbackStrings : ResourceCallbackStrings = this.imageModifierUtil.resourceCallbackStrings;
        logUtil.putF(jre.lang.JavaField.text(resourceCallbackStrings.DONE) + this.image.getName(), this, resourceCallbackStrings.HANDLE_IMAGE);
        this.imageModifierUtil.copy(this.imageArray, this.index, this.image, this.image3);
    }

    public function onFailure(e : haxe.Exception) : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        final resourceCallbackStrings : ResourceCallbackStrings = this.imageModifierUtil.resourceCallbackStrings;
        logUtil.put(Std.string(new StringMaker().append(this.imageModifierUtil.commonStrings.EXCEPTION_LABEL).append(resourceCallbackStrings.ERROR).append(this.image.getName())), this, resourceCallbackStrings.HANDLE_IMAGE, e);
    }

}

