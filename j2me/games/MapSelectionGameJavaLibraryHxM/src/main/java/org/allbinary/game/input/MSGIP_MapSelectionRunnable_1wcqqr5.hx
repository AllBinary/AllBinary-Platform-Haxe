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
package org.allbinary.game.input;

import javax.microedition.lcdui.Canvas;
import org.allbinary.util.BasicArrayList;
import org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil;
import org.allbinary.logic.system.security.licensing.LockedUtil;
import org.allbinary.canvas.Processor;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.displayable.canvas.PreGameSelectorPaintable;
import org.allbinary.game.input.event.GameKeyEventHandler;
import org.allbinary.game.input.event.GameKeyEventUtil;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.media.audio.SecondaryPlayerQueueFactory;
import org.allbinary.media.audio.SelectSound;
import org.allbinary.media.graphics.geography.map.racetrack.MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface;
import org.allbinary.thread.ABRunnable;
import org.allbinary.thread.ThreadObjectUtil;
import org.allbinary.time.TimeDelayHelper;

@:allow(org.allbinary.game.input) class MSGIP_MapSelectionRunnable_1wcqqr5 extends ABRunnable {
    public var jouter : MapSelectionGameInputProcessor;
    private final inputProcessor : MapSelectionGameInputProcessor;
    public function new(jouter : MapSelectionGameInputProcessor, inputProcessor : MapSelectionGameInputProcessor) {
        super();
        this.jouter = jouter;
        this.inputProcessor = inputProcessor;
    }

    public override function run() : Void {
        try {
            this.setRunning(true);
            SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
            final track : Int = this.inputProcessor.preGameSelectorPaintable.getPreGameSelectionForm().getSelectedIndex() + 1;
            final wave : Int = this.inputProcessor.raceTrackGeographicMapInterfaceFactoryInterface.getFirstWaveWithTrack(track);
            this.inputProcessor.gameCanvas.getLayerManager().getGameInfo().setCurrentLevel(wave);
            this.inputProcessor.gameCanvas.buildGameInit(false);
            GameKeyEventHandler.getInstance().removeListener(this.inputProcessor.getPlayerGameInput());
            this.setRunning(false);
        } catch (e : haxe.Exception) {
            this.setRunning(false);
            final logUtil : LogUtil = LogUtil.getInstance();
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
    }

}

