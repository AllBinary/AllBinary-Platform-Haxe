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

@:allow(org.allbinary.thread) class ConcurrentImageLoadingProcessor extends BaseImageLoadingProcessor {
    public final logUtil : LogUtil;
    private final runnable : ABRunnable;
    public function new(imageCache : ImageCache) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.runnable = new CILP_ImageCacheRunnable_0qxk62g(this, imageCache);
    }

    public override function runTask() : Void {
        if (!this.runnable.isRunning()) {
            ImageThreadPool.getInstance().runTask(this.runnable);
        }
    }

}

