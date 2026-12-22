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
package org.allbinary.input;

import org.allbinary.android.input.motion.AnalogLocationInputProcessor;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.GameKeyEventSourceInterface;
import org.allbinary.game.input.GameKeyFactory;
import org.allbinary.game.input.analog.AnalogLocationInput;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.input.event.GameKeyEventFactory;
import org.allbinary.graphics.CustomGPoint;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

class DirectionalAnalogLocationInputProcessor extends AnalogLocationInputProcessor implements GameKeyEventSourceInterface {
    public final logUtil : LogUtil;
    private final inputProcessorArray : haxe.ds.Vector<GameInputProcessor>;
    private final gameKeyFactory : GameKeyFactory;
    private var leftGameKeyEvent : GameKeyEvent;
    private var rightGameKeyEvent : GameKeyEvent;
    private var upGameKeyEvent : GameKeyEvent;
    private var downGameKeyEvent : GameKeyEvent;
    private var leftTriggerGameKeyEvent : GameKeyEvent;
    private var rightTriggerGameKeyEvent : GameKeyEvent;
    public function new(inputProcessorArray : haxe.ds.Vector<GameInputProcessor>) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.gameKeyFactory = GameKeyFactory.getInstance();
        this.leftGameKeyEvent = GameKeyEvent.NONE;
        this.rightGameKeyEvent = GameKeyEvent.NONE;
        this.upGameKeyEvent = GameKeyEvent.NONE;
        this.downGameKeyEvent = GameKeyEvent.NONE;
        this.leftTriggerGameKeyEvent = GameKeyEvent.NONE;
        this.rightTriggerGameKeyEvent = GameKeyEvent.NONE;
        this.inputProcessorArray = inputProcessorArray;
        try {
            this.leftGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.LEFT);
            this.rightGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.RIGHT);
            this.upGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.UP);
            this.downGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.DOWN);
            this.leftTriggerGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.KEY_NUM0);
            this.rightTriggerGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.KEY_NUM5);
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
    }

    public override function process(allbinaryLayerManager : AllBinaryLayerManager, analogLocationInput : AnalogLocationInput) : Void {
        try {
            var customGPoint : CustomGPoint = null;
            customGPoint = analogLocationInput.getCustomGPoint();
            var x : Int = customGPoint.getX();
            var y : Int = customGPoint.getY();
            var leftTrigger : Int = analogLocationInput.getLeftTrigger();
            var rightTrigger : Int = analogLocationInput.getRightTrigger();
            if (x < 0) {
                this.inputProcessorArray[this.leftGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.leftGameKeyEvent, x);
            } else if (x > 0) {
                this.inputProcessorArray[this.rightGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.rightGameKeyEvent, x);
            }
            if (y < 0) {
                this.inputProcessorArray[this.downGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.downGameKeyEvent, y);
            } else if (y > 0) {
                this.inputProcessorArray[this.upGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.upGameKeyEvent, y);
            }
            if (leftTrigger > 0) {
                this.inputProcessorArray[this.leftTriggerGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.leftTriggerGameKeyEvent, leftTrigger);
            }
            if (rightTrigger > 0) {
                this.inputProcessorArray[this.rightTriggerGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.rightTriggerGameKeyEvent, rightTrigger);
            }
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put("Unable to process analog input", this, commonStrings.PROCESS, e);
        }
    }

    public function getSourceId() : Int {
        return 0;
    }

}

