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
package org.allbinary.media.graphics.geography.pathfinding;

import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;

class PathFindingNodeCostInfoFactory extends PathFindingNodeCostInfoFactoryBase {
    private final pathFindingNodeCostInfoAdjacencyList : haxe.ds.Vector<haxe.ds.Vector<PathFindingNodeCostInfo>>;
    public function new(max : Int) {
        super();
        this.pathFindingNodeCostInfoAdjacencyList = haxe.ds.Vector.fromArrayCopy([for (index in 0...max) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...max) null])]);
    }

    // throws Exception
    public override function create(geographicMapInterface : BasicGeographicMap, goingToGeographicMapCellPosition : GeographicMapCellPosition, geographicMapCellPosition : GeographicMapCellPosition, costFromStart : haxe.Int64, costToEnd : haxe.Int64) : Void {
        this.getInstanceFor(goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd);
    }

    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 4) {
            return this.getInstanceFor_GeographicMapCellPosition_GeographicMapCellPosition_long_long(args[0], args[1], args[2], args[3]);
        }
        if (args.length == 2) {
            return this.getInstanceFor_GeographicMapCellPosition_GeographicMapCellPosition(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception
    public function getInstanceFor_GeographicMapCellPosition_GeographicMapCellPosition_long_long(goingToGeographicMapCellPosition : GeographicMapCellPosition, geographicMapCellPosition : GeographicMapCellPosition, costFromStart : haxe.Int64, costToEnd : haxe.Int64) : PathFindingNodeCostInfo {
        var pathFindingNodeCostInfo : PathFindingNodeCostInfo = this.getInstanceFor(goingToGeographicMapCellPosition, geographicMapCellPosition);
        if (pathFindingNodeCostInfo == null) {
            pathFindingNodeCostInfo = new PathFindingNodeCostInfo(costFromStart, costToEnd);
            pathFindingNodeCostInfo.setCalculatedTotalCost();
            { var jta_N66298 = this.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId()]; var jti_N66298 : Int = goingToGeographicMapCellPosition.getId(); jta_N66298[jti_N66298] = pathFindingNodeCostInfo; };
        } else {
            pathFindingNodeCostInfo.setCostFromStart(costFromStart);
            pathFindingNodeCostInfo.setCostToEnd(costToEnd);
            pathFindingNodeCostInfo.setCalculatedTotalCost();
        }
        return pathFindingNodeCostInfo;
    }

    public function getInstanceFor_GeographicMapCellPosition_GeographicMapCellPosition(goingToFromGeographicMapCellPosition : GeographicMapCellPosition, geographicMapCellPosition : GeographicMapCellPosition) : PathFindingNodeCostInfo {
        return this.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId()][goingToFromGeographicMapCellPosition.getId()];
    }

    public override function getTotalCost_BasicGeographicMap_GeographicMapCellPosition_GeographicMapCellPosition(geographicMapInterface : BasicGeographicMap, comingFromGeographicMapCellPosition : GeographicMapCellPosition, geographicMapCellPosition : GeographicMapCellPosition) : haxe.Int64 {
        return this.getInstanceFor(comingFromGeographicMapCellPosition, geographicMapCellPosition).totalCostP;
    }

}

