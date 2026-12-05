/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.layer.Layer;
import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface;
import org.allbinary.media.graphics.geography.map.GeographicMapCellType;

class NullRaceTrackGeographicMap implements RaceTrackGeographicMapInterface {
    public static final NULL_RACE_TRACK_GEOGRAPHIC_MAP : NullRaceTrackGeographicMap = new NullRaceTrackGeographicMap();
    public function getId() : Null<Int> {
        throw new jre.lang.JavaException();
    }

    public function getName() : String {
        throw new jre.lang.JavaException();
    }

    public function reset() : Void {
        throw new jre.lang.JavaException();
    }

    public function getAllBinaryTiledLayer() : AllBinaryTiledLayer {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function getCellPositionsAt(layer : Layer, currentCellPositionArray : haxe.ds.Vector<haxe.ds.Vector<GeographicMapCellPosition>>, cellPositionArray : haxe.ds.Vector<haxe.ds.Vector<GeographicMapCellPosition>>) : Bool {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function getCellPositionAtXY(x : Int, y : Int) : GeographicMapCellPosition {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function getCellPositionAtXYNoThrow(x : Int, y : Int) : GeographicMapCellPosition {
        throw new jre.lang.JavaException();
    }

    public function getCellTypeFromMapCellTypeInt(cellTypeId : Int) : Int {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function getCellTypeAtXY(x : Int, y : Int) : GeographicMapCellType {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function getCellTypeAt(geographicMapCellPosition : GeographicMapCellPosition) : GeographicMapCellType {
        throw new jre.lang.JavaException();
    }

    public function getGeographicMapCellPositionFactory() : BasicGeographicMapCellPositionFactory {
        throw new jre.lang.JavaException();
    }

    public function getGeographicMapCellPositionFactoryInterface() : GeographicMapCellPositionFactoryInterface {
        throw new jre.lang.JavaException();
    }

    public function getForegroundBasicColor() : BasicColor {
        throw new jre.lang.JavaException();
    }

    public function getBackgroundBasicColor() : BasicColor {
        throw new jre.lang.JavaException();
    }

    public function getRaceTrackInfo() : RaceTrackInfo {
        throw new jre.lang.JavaException();
    }

    public function setRaceTrackInfo(aRaceTrackInfo : RaceTrackInfo) : Void {
        throw new jre.lang.JavaException();
    }

    public function getRaceTrackData() : RaceTrackData {
        throw new jre.lang.JavaException();
    }

    public function setRaceTrackData(raceTrackData : RaceTrackData) : Void {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

