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
package org.allbinary.media.graphics.geography.map.racetrack.drop;

import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.game.layer.drop.DropLayerFactory;
import org.allbinary.game.layer.pickup.PickupLayerCircularStaticPool;
import org.allbinary.game.layer.pickup.RaceTrackPickupLayer;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.GPoint;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class RaceTrackRandomDropCellPositionGenerator extends RaceTrackDropCellPositionGenerator {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new RaceTrackRandomDropCellPositionGenerator();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : RaceTrackRandomDropCellPositionGenerator;
    private static function get_SINGLETON() : RaceTrackRandomDropCellPositionGenerator { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static function set_SINGLETON(v : RaceTrackRandomDropCellPositionGenerator) : RaceTrackRandomDropCellPositionGenerator { ensureJavaStaticFields(); return jvalue_SINGLETON = v; }
    private static var SINGLETON(get, set) : RaceTrackRandomDropCellPositionGenerator
    #else
    private static var SINGLETON : RaceTrackRandomDropCellPositionGenerator = new RaceTrackRandomDropCellPositionGenerator()
    #end
    ;
    public static function getInstance() : RaceTrackRandomDropCellPositionGenerator {
        return RaceTrackRandomDropCellPositionGenerator.SINGLETON;
    }

    private final myRandomFactory : MyRandomFactory;
    private final cellsPerRowOrColumn : Int = 3;
    private final totalCells : Int;
    private final rowArray : haxe.ds.Vector<Int>;
    private final columnArray : haxe.ds.Vector<Int>;
    private var cellWidth : Int = 0;
    private var cellHeight : Int = 0;
    public function new() {
        super();
        this.myRandomFactory = MyRandomFactory.getInstance();
        this.totalCells = this.cellsPerRowOrColumn * this.cellsPerRowOrColumn;
        this.rowArray = haxe.ds.Vector.fromArrayCopy(([0, 1, 2, 0, 1, 2, 0, 1, 2] : Array<Int>));
        this.columnArray = haxe.ds.Vector.fromArrayCopy(([0, 0, 0, 1, 1, 1, 2, 2, 2] : Array<Int>));
    }

    // throws Exception
    public override function update(allBinaryGameLayerManager : AllBinaryGameLayerManager, geographicMapInterface : BasicGeographicMap) : Void {
        super.update(allBinaryGameLayerManager, geographicMapInterface);
        var tiledLayer : AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        this.cellWidth = jre.lang.JavaNumber.divide(tiledLayer.getCellWidth(), this.cellsPerRowOrColumn);
        this.cellHeight = jre.lang.JavaNumber.divide(tiledLayer.getCellHeight(), this.cellsPerRowOrColumn);
    }

    // throws Exception
    public override function drop(allBinaryLayerManager : AllBinaryLayerManager, index : Int) : Void {
        var geographicMapCellPosition : GeographicMapCellPosition = (cast this.list.get(index) : GeographicMapCellPosition);
        var point : GPoint = geographicMapCellPosition.getPoint();
        var randomCell : Int = this.myRandomFactory.getAbsoluteNextInt(this.totalCells);
        var row : Int = this.rowArray[randomCell];
        var column : Int = this.columnArray[randomCell];
        var x : Int = point.getX() + (row * this.cellWidth);
        var y : Int = point.getY() + (column * this.cellHeight);
        var pickedUpLayerInterfaceFactory : PickedUpLayerInterfaceFactoryInterface = DropLayerFactory.getInstance().getRandomInstance();
        var tiledLayer : AllBinaryTiledLayer = this.raceTrackGeographicMap.getAllBinaryTiledLayer();
        var pickupLayer : RaceTrackPickupLayer = (cast PickupLayerCircularStaticPool.getInstance().getInstanceXYZ(pickedUpLayerInterfaceFactory, x, y, tiledLayer.getZP() + 3) : RaceTrackPickupLayer);
        pickupLayer.setTiledLayer(tiledLayer);
        allBinaryLayerManager.append(pickupLayer);
    }

}

