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
package org.allbinary.thread;

import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.image.ImageCache;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

@:allow(org.allbinary.thread) class CILP_ImageCacheRunnable_0qxk62g extends ABRunnable {
    public var jouter : ConcurrentImageLoadingProcessor;
    private final imageCache : ImageCache;
    public function new(jouter : ConcurrentImageLoadingProcessor, imageCache : ImageCache) {
        super();
        this.jouter = jouter;
        this.imageCache = imageCache;
    }

    public override function run() : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            this.setRunning(true);
            this.imageCache.waitForLoadNow();
            this.imageCache.loadImages();
            this.imageCache.loadRemainingAnimations();
            this.setRunning(false);
            final progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
            if (!progressCanvas.inProgress) {
                progressCanvas.endFromInitialLazyLoadingComplete();
            }
        } catch (e : haxe.Exception) {
            this.setRunning(false);
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
    }

}

