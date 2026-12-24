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
package org.allbinary.input.automation.module.generic;

//import java.awt.image.BufferedImage;
import jre.io.File;
//import javax.imageio.ImageIO;
import org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType;
import org.allbinary.input.media.image.capture.CaptureWorkerInterface;
import org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton;
import org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent;
import org.allbinary.input.media.image.capture.ProcessingFrameIndexFactory;
import org.allbinary.input.media.image.capture.ScreenScavangerRobot;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.java.number.LongUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.handler.BasicEventHandler;
import org.allbinary.logic.visual.media.MediaDataFactory;
import org.allbinary.media.image.cache.BufferedImageFrameCacheable;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStrings;
import org.allbinary.time.TimeDelayHelper;

class SavedCaptureImagesWorker extends BasicEventHandler implements CaptureWorkerInterface {
    public final logUtil_SavedCaptureImagesWorker : LogUtil;
    private final commonStrings_SavedCaptureImagesWorker : CommonStrings;
    private static var index : haxe.Int64;
    private var running : Bool = false;
    private var screenScavangerRobot : ScreenScavangerRobot;
    private var savedCaptureGenericProfileDataWorkerType : SavedCaptureGenericProfileDataWorkerType;
    public function new(savedCaptureGenericProfileDataWorkerType : SavedCaptureGenericProfileDataWorkerType) {
        super();
        this.logUtil_SavedCaptureImagesWorker = LogUtil.getInstance();
        this.commonStrings_SavedCaptureImagesWorker = CommonStrings.getInstance();
        this.savedCaptureGenericProfileDataWorkerType = savedCaptureGenericProfileDataWorkerType;
        this.screenScavangerRobot = new ScreenScavangerRobot();
        SavedCaptureImagesWorker.index = ProcessingFrameIndexFactory.next();
    }

    // throws Exception
    public function setThread(thread : Thread) : Void {
    }

    // synchronized
    public function isRunning() : Bool {
        return this.running;
    }

    // synchronized
    public function setRunning(running : Bool) : Void {
        this.running = running;
    }

    public function run() : Void {
        try {
            this.logUtil_SavedCaptureImagesWorker.putF(this.commonStrings_SavedCaptureImagesWorker.START, this, this.commonStrings_SavedCaptureImagesWorker.RUN);
            this.setRunning(true);
            var timeHelper : TimeDelayHelper = new TimeDelayHelper(1000);
            while (this.isRunning()) {
                timeHelper.setStartTimeTNT();
                var frame : Null<haxe.Int64> = index;
                var filePathStringBuffer : StringMaker = new StringMaker();
                filePathStringBuffer.append(this.savedCaptureGenericProfileDataWorkerType.getPath());
                filePathStringBuffer.append(LongUtil.fillIn(Std.string(frame)));
                filePathStringBuffer.append(MediaDataFactory.getInstance().JPG.getExtension());
                var filePath : String = Std.string(filePathStringBuffer);
                this.logUtil_SavedCaptureImagesWorker.putF("Loading Image File Path: " + filePath, this, this.commonStrings_SavedCaptureImagesWorker.RUN);
                var file : File = new File(filePath);
                if (file.isFile()) {
                    var bufferedImage : BufferedImage = ImageIO.read(file);
                    jre.lang.JavaField.op(SavedCaptureImagesWorker.index++);
                    CapturedBufferedImagesCacheSingleton.getInstance().add(new BufferedImageFrameCacheable(bufferedImage, frame));
                    var capturedImageEvent : CapturedImageWorkerResultsEvent = new CapturedImageWorkerResultsEvent(this, frame, bufferedImage);
                    this.fireEvent_AllBinaryEventObject(capturedImageEvent);
                } else {
                    this.logUtil_SavedCaptureImagesWorker.putF("Could Not Load File: " + filePath, this, this.commonStrings_SavedCaptureImagesWorker.RUN);
                }
                this.logUtil_SavedCaptureImagesWorker.putF(CommonLabels.getInstance().ELAPSED + timeHelper.getElapsedTNT(), this, this.commonStrings_SavedCaptureImagesWorker.RUN);
                this.setRunning(false);
            }
            this.logUtil_SavedCaptureImagesWorker.putF(this.commonStrings_SavedCaptureImagesWorker.END, this, this.commonStrings_SavedCaptureImagesWorker.RUN);
        } catch (e : haxe.Exception) {
            this.logUtil_SavedCaptureImagesWorker.put(this.commonStrings_SavedCaptureImagesWorker.EXCEPTION, this, this.commonStrings_SavedCaptureImagesWorker.RUN, e);
        }
    }

}

