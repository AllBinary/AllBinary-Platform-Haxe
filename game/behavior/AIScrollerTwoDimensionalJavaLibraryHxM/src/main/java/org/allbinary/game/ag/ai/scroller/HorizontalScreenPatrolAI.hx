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
package org.allbinary.game.ag.ai.scroller;

import javax.microedition.lcdui.Canvas;
import org.allbinary.game.ai.BasicAI;
import org.allbinary.game.input.GameInput;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.media.audio.PlayerQueue;
import org.allbinary.media.audio.SecondaryPlayerQueueFactory;
import org.allbinary.media.audio.Sound;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ABHashtable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class HorizontalScreenPatrolAI extends BasicAI {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SOUND = SmallIntegerSingletonFactory.getInstance().getAt(433);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public var keyDirection : Int;
    private final displayInfoSingleton : DisplayInfoSingleton;
    private var firingX : Int;
    private var firedIndex : Int;
    private final MAX_FIRE : Int = 28;
    private final timeDelayHelper : TimeDelayHelper;
    private final secondaryPlayerQueue : PlayerQueue;
    private final sound : Sound;
    #if cpp
    private static var jvalue_SOUND : Null<Int>;
    private static function get_SOUND() : Null<Int> { ensureJavaStaticFields(); return jvalue_SOUND; }
    public static var SOUND(get, never) : Null<Int>
    #else
    public static final SOUND : Null<Int> = SmallIntegerSingletonFactory.getInstance().getAt(433)
    #end
    ;
    public function new(hashtable : ABHashtable<Any, Any>, ownerLayerInterface : AllBinaryLayer, gameInput : GameInput) {
        super(ownerLayerInterface, gameInput);
        this.keyDirection = Canvas.LEFT;
        this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
        this.firingX = this.displayInfoSingleton.getLastHalfWidth();
        this.firedIndex = 0;
        this.timeDelayHelper = new TimeDelayHelper(240);
        this.secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance();
        this.sound = (cast hashtable.get(HorizontalScreenPatrolAI.SOUND) : Sound);
        if (this.sound == null) {
            throw new jre.lang.JavaException("No Sound Provided!!");
        }
    }

    // throws Exception
    public override function processAI(allBinaryLayerManager : AllBinaryLayerManager) : Void {
        super.processKeyAI(this.keyDirection);
        if (this.timeDelayHelper.isTimeTNT()) {
            var layerInterface : AllBinaryLayer = this.getOwnerLayerInterface();
            var currentOwnerLayerX : Int = layerInterface.getXP();
            if (currentOwnerLayerX < -layerInterface.getWidth()) {
                var y : Int = MyRandomFactory.getInstance().getAbsoluteNextIntAllowZero(50);
                layerInterface.setPosition(this.displayInfoSingleton.getLastWidth() + layerInterface.getWidth() + 50, y, layerInterface.getZP());
                this.firedIndex = 0;
                this.firingX = this.displayInfoSingleton.getLastHalfWidth() + MyRandomFactory.getInstance().getNextInt(this.displayInfoSingleton.getLastHalfWidth());
                this.secondaryPlayerQueue.add(this.sound);
            }
            if (currentOwnerLayerX < this.firingX && currentOwnerLayerX > -layerInterface.getWidth()) {
                super.processKeyAI(Canvas.KEY_NUM1);
                final gameLayerManager : AllBinaryGameLayerManager = (cast allBinaryLayerManager : AllBinaryGameLayerManager);
                var FIRE : Int = (gameLayerManager.getGameInfo().getCurrentLevel() + 12) >> 2;
                if (FIRE > this.MAX_FIRE) {
                    FIRE = this.MAX_FIRE;
                }
                if (this.firedIndex > FIRE) {
                    this.firedIndex = 0;
                    this.firingX = Integer.MIN_VALUE;
                }
                this.firedIndex++;
            }
        }
    }

    public function nextDirection() : Void {
    }

}

