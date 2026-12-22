/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
package org.allbinary.game.layer.unit;

import org.allbinary.J2MEUtil;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.layer.SteeringVisitor;
import org.allbinary.game.layer.AdvancedRTSGameLayer;
import org.allbinary.game.layer.MultipassWaypointPathRunnable;
import org.allbinary.game.layer.RTSLayer;
import org.allbinary.game.layer.WaypointPathRunnable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.game.layer.PathFindingLayerInterface;
import org.allbinary.game.layer.WaypointPathRunnableBase;
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
import org.allbinary.game.layer.waypoint.WaypointBase;
import org.allbinary.game.tracking.TrackingEventHandler;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.java.bool.BooleanFactory;
import org.allbinary.math.LayerDistanceUtil;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.thread.ThreadPool;
import org.allbinary.time.TimeDelayHelper;

@:allow(org.allbinary.game.layer.unit) class UWB2_BuildingSteeringVisitor_18be6je extends SteeringVisitor {
    public var jouter : UnitWaypointBehavior2;
    private final positionList : BasicArrayList;
    public override function visit_Any(anyType : Any) : Any {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            if (this.getList().size() > 0) {
                final allbinaryLayer : AllBinaryLayer = (cast this.getList().get(0) : AllBinaryLayer);
                final cellPosition : GeographicMapCellPosition = (cast this.getPositionList().get(0) : GeographicMapCellPosition);
                final clear : Bool = this.jouter.buildingChase(allbinaryLayer, cellPosition);
                if (clear) {
                    this.getList().clear();
                    this.positionList.clear();
                    return NullUtil.getInstance().NULL_OBJECT;
                }
                return BooleanFactory.getInstance().FALSE;
            }
            return NullUtil.getInstance().NULL_OBJECT;
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, "visit", e);
            return NullUtil.getInstance().NULL_OBJECT;
        }
    }

    public function getPositionList() : BasicArrayList {
        return this.positionList;
    }

    public function new(jouter : UnitWaypointBehavior2) {
        super();
        this.positionList = new BasicArrayListD();
        this.jouter = jouter;
    }

}

