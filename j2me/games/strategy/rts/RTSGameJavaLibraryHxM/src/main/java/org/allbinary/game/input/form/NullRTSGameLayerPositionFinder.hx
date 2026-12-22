/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullRTSGameLayerPositionFinder implements LayerPositionFinderInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new NullRTSGameLayerPositionFinder();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : NullRTSGameLayerPositionFinder;
    private static function get_instance() : NullRTSGameLayerPositionFinder { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : NullRTSGameLayerPositionFinder
    #else
    private static final instance : NullRTSGameLayerPositionFinder = new NullRTSGameLayerPositionFinder()
    #end
    ;
    public static function getInstance() : NullRTSGameLayerPositionFinder {
        return NullRTSGameLayerPositionFinder.instance;
    }

    public function new() {
    }

    public function getLayerInterface(geographicMapCellPosition : GeographicMapCellPosition) : AllBinaryLayer {
        var layerInterface : AllBinaryLayer = DropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition);
        return layerInterface;
    }

}

