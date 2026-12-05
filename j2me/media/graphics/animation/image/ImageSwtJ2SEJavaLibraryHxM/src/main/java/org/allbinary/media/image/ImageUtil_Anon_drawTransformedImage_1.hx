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
package org.allbinary.media.image;

import org.eclipse.swt.SWT;
import org.eclipse.swt.widgets.Canvas;
import org.eclipse.swt.widgets.Composite;
import org.eclipse.swt.graphics.GC;
import org.eclipse.swt.graphics.ImageData;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonLabels;
import org.eclipse.swt.events.PaintEvent;
import org.eclipse.swt.events.PaintListener;
import org.eclipse.swt.graphics.Transform;
import org.eclipse.swt.widgets.Display;
import org.microemu.app.BareMain;
import org.eclipse.swt.graphics.Image;

@:allow(org.allbinary.media.image) class ImageUtil_Anon_drawTransformedImage_1 implements PaintListener {
    public var dx : Int;
    public var dy : Int;
    public var image : Image;
    public var width : Int;
    public var height : Int;
    public function new(dx : Int, dy : Int, image : Image, width : Int, height : Int) {
        this.dx = dx;
        this.dy = dy;
        this.image = image;
        this.width = width;
        this.height = height;
    }

    public function paintControl(event : PaintEvent) : Void {
        final gc : GC = event.gc;
        final affineTransform : Transform = new Transform(gc.getDevice());
        affineTransform.translate(dx, dy);
        gc.setAntialias(SWT.ON);
        gc.setInterpolation(SWT.HIGH);
        gc.drawImage(image, 0, 0, image.getBounds().width, image.getBounds().height, 0, 0, width, height);
    }

}

