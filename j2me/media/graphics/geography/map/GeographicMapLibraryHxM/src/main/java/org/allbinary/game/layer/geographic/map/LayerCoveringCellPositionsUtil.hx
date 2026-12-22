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
package org.allbinary.game.layer.geographic.map;

import org.allbinary.util.BasicArrayList;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.CellPositionsUtil;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class LayerCoveringCellPositionsUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new LayerCoveringCellPositionsUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : LayerCoveringCellPositionsUtil;
    private static function get_instance() : LayerCoveringCellPositionsUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : LayerCoveringCellPositionsUtil
    #else
    private static final instance : LayerCoveringCellPositionsUtil = new LayerCoveringCellPositionsUtil()
    #end
    ;
    public static function getInstance() : LayerCoveringCellPositionsUtil {
        return LayerCoveringCellPositionsUtil.instance;
    }

    private final cellPositionsUtil : CellPositionsUtil = CellPositionsUtil.getInstance();
    // throws Exception
    public function getAllXY(geographicMapInterface : BasicGeographicMap, layerInterface : AllBinaryLayer, x : Int, y : Int, reusableList : BasicArrayList) : BasicArrayList {
        final topLeftGeographicMapCellPosition : GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y);
        return this.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList);
    }

    // throws Exception
    public function getAll(geographicMapInterface : BasicGeographicMap, topLeftGeographicMapCellPosition : GeographicMapCellPosition, layerInterface : AllBinaryLayer, reusableList : BasicArrayList) : BasicArrayList {
        reusableList.clear();
        var columns : Int = jre.lang.JavaNumber.divide(layerInterface.getWidth(), geographicMapInterface.getAllBinaryTiledLayer().getCellWidth());
        var rows : Int = jre.lang.JavaNumber.divide(layerInterface.getHeight(), geographicMapInterface.getAllBinaryTiledLayer().getCellHeight());
        if (columns == 0) {
            columns = 1;
        }
        if (rows == 0) {
            rows = 1;
        }
        return this.cellPositionsUtil.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList);
    }

    public function new() {
    }
}

