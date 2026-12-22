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
package org.allbinary.input.media.image.capture;

//import java.awt.image.BufferedImage;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.logic.util.event.handler.BasicEventHandler;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStrings;
import org.allbinary.time.TimeDelayHelper;

class SaveCapturedImageWorker extends BasicEventHandler implements CapturedImageWorkerResultsListener {
    public final logUtil_SaveCapturedImageWorker : LogUtil;
    public final commonStrings_SaveCapturedImageWorker : CommonStrings;
    private var running : Bool = false;
    private var capturedImageWorkerResultsEventVector : BasicArrayList;
    public function new() {
        super();
        this.logUtil_SaveCapturedImageWorker = LogUtil.getInstance();
        this.commonStrings_SaveCapturedImageWorker = CommonStrings.getInstance();
        this.capturedImageWorkerResultsEventVector = new BasicArrayListD();
    }

    // synchronized
    public function isRunning() : Bool {
        return this.running;
    }

    // synchronized
    public function setRunning(running : Bool) : Void {
        this.running = running;
    }

    public function onCaptureEvent(capturedImageEvent : CapturedImageWorkerResultsEvent) : Void {
        this.capturedImageWorkerResultsEventVector.add(capturedImageEvent);
        this.run();
    }

    public function onEvent(allBinaryEventObject : AllBinaryEventObject) : Void {
        this.onCaptureEvent((cast allBinaryEventObject : CapturedImageWorkerResultsEvent));
    }

    public function run() : Void {
        try {
            this.logUtil_SaveCapturedImageWorker.putF(this.commonStrings_SaveCapturedImageWorker.START, this, this.commonStrings_SaveCapturedImageWorker.RUN);
            this.setRunning(true);
            var timeHelper : TimeDelayHelper = new TimeDelayHelper(1000);
            timeHelper.setStartTimeTNT();
            var capturedImageWorkerResultsEvent : CapturedImageWorkerResultsEvent = ((cast this.capturedImageWorkerResultsEventVector.get(0) : CapturedImageWorkerResultsEvent));
            var screenBufferedImage : BufferedImage = capturedImageWorkerResultsEvent.getBufferedImage();
            new CapturedImageInputOutput().save(screenBufferedImage, capturedImageWorkerResultsEvent.getFrame());
            this.capturedImageWorkerResultsEventVector.remove(capturedImageWorkerResultsEvent);
            this.logUtil_SaveCapturedImageWorker.putF(CommonLabels.getInstance().ELAPSED + timeHelper.getElapsedTNT(), this, this.commonStrings_SaveCapturedImageWorker.RUN);
            this.setRunning(false);
            this.logUtil_SaveCapturedImageWorker.putF(this.commonStrings_SaveCapturedImageWorker.END, this, this.commonStrings_SaveCapturedImageWorker.RUN);
        } catch (e : haxe.Exception) {
            this.logUtil_SaveCapturedImageWorker.put(this.commonStrings_SaveCapturedImageWorker.EXCEPTION, this, this.commonStrings_SaveCapturedImageWorker.RUN, e);
        }
    }

}

