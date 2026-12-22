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

import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface;
import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.GeographicMapCellType;

class BaseRaceTrackGeographicMap extends BasicGeographicMap implements RaceTrackGeographicMapInterface {
    public final logUtil : LogUtil;
    private var raceTrackInfo : RaceTrackInfo;
    private var raceTrackData : RaceTrackData;
    private var miniGeographicMap : BasicGeographicMap;
    public function new(raceTrackInfo : RaceTrackInfo, raceTrackData : RaceTrackData, tiledLayer : AllBinaryTiledLayer, miniGeographicMap : BasicGeographicMap, geographicMapCellPositionFactoryInterface : GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory : GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory : GeographicMapCellTypeFactory) {
        super(raceTrackInfo.getId(), raceTrackInfo.getName(), raceTrackData.getCellTypeIdToGeographicMapCellTypeArray(), tiledLayer, raceTrackInfo.getForegroundBasicColor(), raceTrackInfo.getBackgroundBasicColor(), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory);
        this.logUtil = LogUtil.getInstance();
        this.raceTrackInfo = raceTrackInfo;
        this.raceTrackData = raceTrackData;
        this.miniGeographicMap = miniGeographicMap;
        var miniTiledLayer : AllBinaryTiledLayer = this.miniGeographicMap.getAllBinaryTiledLayer();
        if (miniTiledLayer.getColumns() != this.getGeographicMapCellPositionFactory().getColumns()) {
            final error : String = Std.string(new StringMaker().append("RaceTrackMap has incorrect Mini Map columns: ").appendint(jre.lang.JavaNumber.toInt(miniTiledLayer.getColumns())).append(" != ").appendint(jre.lang.JavaNumber.toInt(this.getGeographicMapCellPositionFactory().getColumns())));
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR);
            throw new jre.lang.JavaException(error);
        }
        if (miniTiledLayer.getRows() != this.getGeographicMapCellPositionFactory().getRows()) {
            var error : String = "RaceTrackMap has incorrect Mini Map rows";
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR);
            throw new jre.lang.JavaException(error);
        }
    }

    public function getRaceTrackInfo() : RaceTrackInfo {
        return this.raceTrackInfo;
    }

    public function setRaceTrackInfo(aRaceTrackInfo : RaceTrackInfo) : Void {
        this.raceTrackInfo = aRaceTrackInfo;
    }

    public function setMiniBasicGeographicMap(miniBasicGeographicMap : BasicGeographicMap) : Void {
        this.miniGeographicMap = miniBasicGeographicMap;
    }

    public function getMiniBasicGeographicMap() : BasicGeographicMap {
        return this.miniGeographicMap;
    }

    public function getRaceTrackData() : RaceTrackData {
        return this.raceTrackData;
    }

    public function setRaceTrackData(raceTrackData : RaceTrackData) : Void {
        this.raceTrackData = raceTrackData;
    }

    public override function getId() : Null<Int> {
        return super.getId();
    }

    public override function getName() : String {
        return super.getName();
    }

    public override function reset() : Void {
        super.reset();
    }

    public override function getAllBinaryTiledLayer() : AllBinaryTiledLayer {
        return super.getAllBinaryTiledLayer();
    }

    public override function getCellTypeFromMapCellTypeInt(cellTypeId : Int) : Int {
        return super.getCellTypeFromMapCellTypeInt(cellTypeId);
    }

    // throws Exception
    public override function getCellTypeAt(cellPosition : GeographicMapCellPosition) : GeographicMapCellType {
        return super.getCellTypeAt(cellPosition);
    }

    public override function getForegroundBasicColor() : BasicColor {
        return super.getForegroundBasicColor();
    }

    public override function getBackgroundBasicColor() : BasicColor {
        return super.getBackgroundBasicColor();
    }

}

