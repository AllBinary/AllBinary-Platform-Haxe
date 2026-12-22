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
package org.allbinary.game.input.form;

import org.allbinary.game.input.LayerPositionFinderInterface;
import org.allbinary.game.layer.waypoint.WaypointCellPositionHistory;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AdvancedRTSGameLayerPositionFinder implements LayerPositionFinderInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AdvancedRTSGameLayerPositionFinder();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AdvancedRTSGameLayerPositionFinder;
    private static function get_instance() : AdvancedRTSGameLayerPositionFinder { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AdvancedRTSGameLayerPositionFinder
    #else
    private static final instance : AdvancedRTSGameLayerPositionFinder = new AdvancedRTSGameLayerPositionFinder()
    #end
    ;
    public static function getInstance() : AdvancedRTSGameLayerPositionFinder {
        return AdvancedRTSGameLayerPositionFinder.instance;
    }

    public function new() {
    }

    public function getLayerInterface(geographicMapCellPosition : GeographicMapCellPosition) : AllBinaryLayer {
        var layerInterface : AllBinaryLayer = DropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition);
        if (layerInterface == AllBinaryLayer.NULL_ALLBINARY_LAYER) {
            layerInterface = WaypointCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition);
        }
        return layerInterface;
    }

}

