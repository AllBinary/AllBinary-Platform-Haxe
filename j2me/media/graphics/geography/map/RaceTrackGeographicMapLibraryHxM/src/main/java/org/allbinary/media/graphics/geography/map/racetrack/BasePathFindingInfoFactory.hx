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
package org.allbinary.media.graphics.geography.map.racetrack;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory;
import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo;
import org.allbinary.media.graphics.geography.pathfinding.PathFindingNode;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface;
import org.allbinary.string.CommonSeps;

@:allow(org.allbinary.media.graphics.geography.map.racetrack) class BasePathFindingInfoFactory {
    public final logUtil : LogUtil = LogUtil.getInstance();
    // throws Exception
    public function init(geographicMapInterface : BasicGeographicMap, pathFindingInfo : PathFindingInfo, mapArray : haxe.ds.Vector<haxe.ds.Vector<Int>>) : Void {
        geographicMapInterface.getGeographicMapCellPositionFactory().visit(new BPFIF_RaceTrackGeographicMapCell_1ffl5tw(this, this, geographicMapInterface, pathFindingInfo, mapArray));
    }

    // throws Exception
    private function addStartPathFindingNode(pathFindingInfo : PathFindingInfo, startGeographicMapCellPosition : GeographicMapCellPosition) : Void {
        pathFindingInfo.addStartPathFindingNode(new PathFindingNode(NullUtil.getInstance().NULL_OBJECT, startGeographicMapCellPosition));
    }

    // throws Exception
    private function addEndPathFindingNode(pathFindingInfo : PathFindingInfo, endGeographicMapCellPosition : GeographicMapCellPosition) : Void {
        pathFindingInfo.addEndPathFindingNode(new PathFindingNode(NullUtil.getInstance().NULL_OBJECT, endGeographicMapCellPosition));
    }

    // throws Exception
    public function getInstancePathFindingInfo(geographicMapInterface : BasicGeographicMap, graphArray : haxe.ds.Vector<haxe.ds.Vector<Int>>) : PathFindingInfo {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

