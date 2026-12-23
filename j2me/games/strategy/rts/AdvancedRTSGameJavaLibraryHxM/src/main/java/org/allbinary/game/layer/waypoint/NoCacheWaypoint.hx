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
package org.allbinary.game.layer.waypoint;

import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.PathFindingLayerInterface;
import org.allbinary.game.layer.RTSLayerEvent;
import org.allbinary.game.layer.building.event.BuildingEventListenerInterface;
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
import org.allbinary.game.layer.unit.UnitWaypointBehavior;
import org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory;
import org.allbinary.logic.communication.log.ForcedLogUtil;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.logic.util.event.EventStrings;
import org.allbinary.media.audio.Sound;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory;
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
import org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator;
import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap;
import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo;
import org.allbinary.media.graphics.geography.pathfinding.PathGenerator;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListUtil;

class NoCacheWaypoint extends WaypointBase implements BuildingEventListenerInterface {
    public final ownerLayer : PathFindingLayerInterface;
    public function new(ownerLayer : PathFindingLayerInterface, sound : Sound) {
        super(sound);
        this.ownerLayer = ownerLayer;
    }

    // throws Exception
    public override function setAllBinaryGameLayerManager(allBinaryGameLayerManager : AllBinaryGameLayerManager) : Void {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    }

    public function releaseCachedPaths() : Void {
    }

    // throws Exception
    public override function getPathsListFromCacheOnly(geographicMapCellPosition : GeographicMapCellPosition) : BasicArrayList {
        return BasicArrayListUtil.getInstance().getImmutableInstance();
    }

    // throws Exception
    public override function getPathsListRunnable(geographicMapCellPosition : GeographicMapCellPosition) : BasicArrayList {
        return this.createPaths(geographicMapCellPosition);
    }

    // throws Exception
    public function getEndGeographicMapCellPosition(startGeographicMapCellPosition : GeographicMapCellPosition) : GeographicMapCellPosition {
        final endList : BasicArrayList = this.ownerLayer.getEndGeographicMapCellPositionList();
        var endGeographicMapCellPosition : GeographicMapCellPosition = (cast BasicArrayListUtil.getInstance().getRandom(endList) : GeographicMapCellPosition);
        if (startGeographicMapCellPosition == endGeographicMapCellPosition) {
            {
                var index : Int = endList.size() - 1;
                while (index >= 0) {
                endGeographicMapCellPosition = (cast endList.get(index) : GeographicMapCellPosition);
                if (startGeographicMapCellPosition != endGeographicMapCellPosition) {
                    break;
                }
                    index--;
                }
            }
        }
        return endGeographicMapCellPosition;
    }

    // throws Exception
    private function createPaths(startGeographicMapCellPosition : GeographicMapCellPosition) : BasicArrayList {
        final endGeographicMapCellPosition : GeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition);
        if (endGeographicMapCellPosition == null) {
            return BasicArrayListUtil.getInstance().getImmutableInstance();
        }
        if (startGeographicMapCellPosition == endGeographicMapCellPosition) {
            if (this.ownerLayer.shouldHandleStartSameAsEnd()) {
                return BasicArrayListUtil.getInstance().getImmutableInstance();
            } else {
                throw new jre.lang.JavaException("Start should not be End: " + endGeographicMapCellPosition);
            }
        }
        final geographicMapCompositeInterface : GeographicMapCompositeInterface = (cast this.allBinaryGameLayerManagerP : GeographicMapCompositeInterface);
        final geographicMapInterface : BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        final raceTrackGeographicMap : RaceTrackGeographicMap = (cast geographicMapInterface : RaceTrackGeographicMap);
        final raceTrackGeographicMapCellTypeFactory : GeographicMapCellTypeFactory = raceTrackGeographicMap.getGeographicMapCellTypeFactory();
        final customMapGenerator : CustomMapGenerator = (cast raceTrackGeographicMap.getCustomMapGenerator() : CustomMapGenerator);
        customMapGenerator.copyMapIntoCustomMap();
        final customMapArray : haxe.ds.Vector<haxe.ds.Vector<Int>> = customMapGenerator.getCustomMapArray();
        { var jta_N67947 = customMapArray[startGeographicMapCellPosition.getRow()]; var jti_N67947 : Int = startGeographicMapCellPosition.getColumn(); jta_N67947[jti_N67947] = raceTrackGeographicMapCellTypeFactory.getStartType(); };
        { var jta_N68024 = customMapArray[endGeographicMapCellPosition.getRow()]; var jti_N68024 : Int = endGeographicMapCellPosition.getColumn(); jta_N68024[jti_N68024] = raceTrackGeographicMapCellTypeFactory.getEndType(); };
        final pathFindingInfo : PathFindingInfo = PathFindingInfoFactory.getInstance().getInstancePathFindingInfo(raceTrackGeographicMap, customMapArray);
        final list : BasicArrayList = PathGenerator.getInstance().getInstanceNoCache(geographicMapInterface, pathFindingInfo, 2);
        if (list.size() < 1) {
            throw new jre.lang.JavaException("Path may have been cleared by clearing caching");
        }
        return list;
    }

    public override function onEvent(eventObject : AllBinaryEventObject) : Void {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }

    // throws Exception
    public function onBuildingEvent(event : RTSLayerEvent) : Void {
    }

    public override function reset() : Void {
        this.getConnectedWaypointList().clear();
    }

    // throws Exception
    public override function visit_PathFindingLayerInterface(unitLayer : PathFindingLayerInterface) : Void {
        if (unitLayer.getGroupInterface()[0] != this.ownerLayer.getGroupInterface()[0]) {
            return;
        }
        final size : Int = this.getConnectedWaypointList().size();
        if (size > 0) {
            final unitWaypointBehavior : UnitWaypointBehavior = (cast unitLayer.getWaypointBehavior() : UnitWaypointBehavior);
            while (this.getConnectedWaypointList().size() > 0) {
                final rtsLayer : CollidableDestroyableDamageableLayer = (cast this.getConnectedWaypointList().get(0) : CollidableDestroyableDamageableLayer);
                if (rtsLayer.isDestroyed()) {
                    this.getConnectedWaypointList().remove(rtsLayer);
                } else {
                    unitLayer.handleCost(this.ownerLayer);
                    unitWaypointBehavior.insertWaypoint(0, rtsLayer);
                    break;
                }
            }
        }
    }

}

