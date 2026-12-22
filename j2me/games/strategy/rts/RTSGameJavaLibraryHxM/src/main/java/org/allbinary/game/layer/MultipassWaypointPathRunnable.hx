/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
package org.allbinary.game.layer;

import org.allbinary.logic.NullUtil;
import org.allbinary.thread.ARunnable;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.pathfinding.MultipassState;
import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListUtil;

@:allow(org.allbinary.game.layer) class MultipassWaypointPathRunnable extends WaypointPathRunnableBase {
    public final logUtil : LogUtil;
    private final basicArrayListUtil : BasicArrayListUtil;
    private final multipassState : MultipassState;
    private var done : Bool;
    private var list : BasicArrayList;
    private var pathFindingInfo : Any;
    private final FIRST_RUNNABLE : Runnable;
    private final SECOND_RUNNABLE : Runnable;
    private final END_RUNNABLE : Runnable;
    private final ALREADY_ENDED_RUNNABLE : Runnable;
    private var currentPassRunnable : Runnable;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.basicArrayListUtil = BasicArrayListUtil.getInstance();
        this.multipassState = new MultipassState();
        this.done = false;
        this.list = this.basicArrayListUtil.getImmutableInstance();
        this.pathFindingInfo = NullUtil.getInstance().NULL_OBJECT;
        this.FIRST_RUNNABLE = new MWPR_FirstRunnable_1xqo1ql(this, this);
        this.SECOND_RUNNABLE = new MWPR_SecondRunnable_1v01psw(this, this);
        this.END_RUNNABLE = new MWPR_EndRunnable_19k4vp6(this, this);
        this.ALREADY_ENDED_RUNNABLE = new MWPR_Anon_ALREADY_ENDED_RUNNABLE_1hvcudo();
        this.currentPassRunnable = this.FIRST_RUNNABLE;
    }

    public override function setRunning(isRunning : Bool) : Void {
        this.runningP = isRunning;
        if (this.runningP) {
            this.reset();
            this.done = false;
        }
    }

    public override function run() : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            this.currentPassRunnable.run();
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
        }
    }

    private function reset2() : Void {
        this.multipassState.step = 0;
        this.multipassState.iteration = 0;
        this.multipassState.iteration2 = 0;
        this.pathFindingInfo = NullUtil.getInstance().NULL_OBJECT;
    }

    private function finish() : Void {
        this.reset2();
        this.currentPassRunnable = this.ALREADY_ENDED_RUNNABLE;
        this.done = true;
    }

    public override function isDone() : Bool {
        return this.done;
    }

    public override function reset() : Void {
        this.reset2();
        this.currentPassRunnable = this.FIRST_RUNNABLE;
        this.done = false;
    }

    private function processFirstRunnable() : Void {
        try {
            this.pathFindingLayer.getWaypointRunnableLogHelper().start(this.pathFindingLayer);
            this.reset2();
            final geographicMapCellPosition : GeographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition();
            if (geographicMapCellPosition == null) {
                throw new jre.lang.JavaException("Should never be running here");
            }
            this.pathFindingInfo = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathFindingInfo(geographicMapCellPosition);
            final localPathFindingInfo : PathFindingInfo = (cast this.pathFindingInfo : PathFindingInfo);
            this.list = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition, localPathFindingInfo, this.multipassState);
            if (this.list != this.basicArrayListUtil.getImmutableInstance()) {
                this.END_RUNNABLE.run();
            } else {
                this.currentPassRunnable = this.SECOND_RUNNABLE;
            }
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            this.finish();
        }
    }

    private function processSecondRunnable() : Void {
        try {
            final geographicMapCellPosition : GeographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition();
            final localPathFindingInfo : PathFindingInfo = (cast this.pathFindingInfo : PathFindingInfo);
            this.list = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition, localPathFindingInfo, this.multipassState);
            if (this.list != this.basicArrayListUtil.getImmutableInstance()) {
                this.END_RUNNABLE.run();
            }
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            this.finish();
        }
    }

    private function processEndRunnable() : Void {
        try {
            final waypointBehavior : WaypointBehaviorBase = this.pathFindingLayer.getWaypointBehavior();
            waypointBehavior.setWaypointPathsList(this.list);
            this.pathFindingLayer.getWaypointRunnableLogHelper().end(this.pathFindingLayer);
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
        }
        this.finish();
    }

}

