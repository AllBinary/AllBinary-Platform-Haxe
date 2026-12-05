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

@:allow(org.allbinary.media.graphics.geography.map.racetrack) class BPFIF_RaceTrackGeographicMapCell_1ffl5tw implements GeographicMapCellPositionFactoryInitVisitorInterface {
    public var jouter : BasePathFindingInfoFactory;
    private var startLineId : Int;
    private var finishLineId : Int;
    private final pathFindingInfoFactory : BasePathFindingInfoFactory;
    private final geographicMapInterface : BasicGeographicMap;
    private final pathFindingInfo : PathFindingInfo;
    private final mapArray : haxe.ds.Vector<haxe.ds.Vector<Int>>;
    public function new(jouter : BasePathFindingInfoFactory, pathFindingInfoFactory : BasePathFindingInfoFactory, geographicMapInterface : BasicGeographicMap, pathFindingInfo : PathFindingInfo, mapArray : haxe.ds.Vector<haxe.ds.Vector<Int>>) {
        this.jouter = jouter;
        this.pathFindingInfoFactory = pathFindingInfoFactory;
        this.geographicMapInterface = geographicMapInterface;
        this.pathFindingInfo = pathFindingInfo;
        this.mapArray = mapArray;
        final raceTrackGeographicMapCellTypeFactory : GeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory();
        this.startLineId = raceTrackGeographicMapCellTypeFactory.getStartType();
        this.finishLineId = raceTrackGeographicMapCellTypeFactory.getEndType();
    }

    // throws Exception
    public function visit(tiledLayer : AllBinaryTiledLayer, cellPosition : GeographicMapCellPosition) : Void {
        final row : Int = cellPosition.getRow();
        final column : Int = cellPosition.getColumn();
        try {
            final cellTypeId : Int = this.mapArray[row][column];
            final geographicCellType : Int = this.geographicMapInterface.getCellTypeFromMapCellTypeInt(cellTypeId);
            if (geographicCellType == this.startLineId) {
                this.pathFindingInfoFactory.addStartPathFindingNode(this.pathFindingInfo, cellPosition);
            }
            if (geographicCellType == this.finishLineId) {
                if (geographicCellType == this.startLineId) {
                    this.pathFindingInfoFactory.addEndPathFindingNode(this.pathFindingInfo, this.geographicMapInterface.getGeographicMapCellPositionFactoryInterface().getInstanceFor(this.geographicMapInterface, cellPosition.getColumn(), cellPosition.getRow(), tiledLayer.getColumns(), tiledLayer.getRows(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight()));
                } else {
                    this.pathFindingInfoFactory.addEndPathFindingNode(this.pathFindingInfo, cellPosition);
                }
            }
            final raceTrackGeographicMapCellTypeFactory : GeographicMapCellTypeFactory = this.geographicMapInterface.getGeographicMapCellTypeFactory();
            final geographicMapCellTypeFactory : GeographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
            if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellTypeFactory.get(geographicCellType))) {
                RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().track(cellPosition);
            } else {
            }
        } catch (e : haxe.Exception) {
            final commonSeps : CommonSeps = CommonSeps.getInstance();
            this.pathFindingInfoFactory.logUtil.put(Std.string(new StringMaker().append(commonSeps.BRACKET_OPEN).appendint(row).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(column).append("] in [").appendint(this.mapArray.length).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(this.mapArray[0].length).append(commonSeps.BRACKET_CLOSE)), this, "visit", e);
            throw e;
        }
    }

}

