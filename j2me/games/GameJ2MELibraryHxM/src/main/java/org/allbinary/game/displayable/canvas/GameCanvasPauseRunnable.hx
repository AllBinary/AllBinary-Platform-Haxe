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
package org.allbinary.game.displayable.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

class GameCanvasPauseRunnable extends GameRunnable {
    public final logUtil : LogUtil;
    private final allBinaryGameCanvas : AllBinaryGameCanvas;
    public function new(allBinaryGameCanvas : AllBinaryGameCanvas) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.allBinaryGameCanvas = allBinaryGameCanvas;
    }

    public override function run() : Void {
    }

    // throws Exception
    public override function processLoopSleep() : Void {
        try {
            final features : Features = Features.getInstance();
            final isOpenGL : Bool = features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL);
            if (isOpenGL) {
                this.allBinaryGameCanvas.processSleep();
            }
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
    }

}

