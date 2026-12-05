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
package org.allbinary.image;

import jre.io.InputStream;
import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.NullImage;
import org.allbinary.J2MEUtil;
import org.allbinary.TsUtil;
import org.allbinary.animation.image.LazyImageRotationAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.canvas.Processor;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.data.resource.ResourceUtil;
import org.allbinary.game.canvas.ABToGBUtil;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.gd.resource.GDLazyResources;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.system.Memory;
import org.allbinary.thread.BaseImageLoadingProcessor;
import org.allbinary.thread.ConcurrentImageLoadingProcessor;
import org.allbinary.thread.SynchObject;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.ABSystemWrapper;

@:allow(org.allbinary.image) class ImageCache_HTMLEndProcessor extends Processor {
    public var jouter : ImageCache;
    public override function process() : Void {
        final size : Int = (cast this.jouter.gdResources : GDResources).currentLayoutRequiredTotal;
        if (size == 0) {
            final progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
            progressCanvas.endIfPaintedSinceStart();
        } else if (this.jouter.totalLoaded > Std.int(size / 12)) {
            final progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
            progressCanvas.endIfPaintedSinceStart();
            this.jouter.endProcessor = (cast new ImageCache_NotHTMLEndProcessor(this.jouter) : Processor);
        }
    }

    public function new(jouter : ImageCache) {
        super();
        this.jouter = jouter;
    }

}

