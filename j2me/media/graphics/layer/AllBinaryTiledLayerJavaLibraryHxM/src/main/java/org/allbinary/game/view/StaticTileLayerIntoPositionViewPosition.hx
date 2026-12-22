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
package org.allbinary.game.view;

import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.Layer;
import org.allbinary.layer.NullLayer;
import org.allbinary.view.ViewPosition;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class StaticTileLayerIntoPositionViewPosition extends ViewPosition {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_tiledLayer = NullLayer.getInstance();
            jvalue_layer = AllBinaryLayer.NULL_ALLBINARY_LAYER;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_tiledLayer : Layer;
    private static function get_tiledLayer() : Layer { ensureJavaStaticFields(); return jvalue_tiledLayer; }
    private static function set_tiledLayer(v : Layer) : Layer { ensureJavaStaticFields(); return jvalue_tiledLayer = v; }
    private static var tiledLayer(get, set) : Layer
    #else
    private static var tiledLayer : Layer = NullLayer.getInstance()
    #end
    ;
    #if cpp
    private static var jvalue_layer : AllBinaryLayer;
    private static function get_layer() : AllBinaryLayer { ensureJavaStaticFields(); return jvalue_layer; }
    private static function set_layer(v : AllBinaryLayer) : AllBinaryLayer { ensureJavaStaticFields(); return jvalue_layer = v; }
    public static var layer(get, set) : AllBinaryLayer
    #else
    public static var layer : AllBinaryLayer = AllBinaryLayer.NULL_ALLBINARY_LAYER
    #end
    ;
    public function new() {
        super(0, 0, 0);
    }

    public override function getX() : Int {
        return super.getX() - StaticTileLayerIntoPositionViewPosition.tiledLayer.getXP();
    }

    public override function getY() : Int {
        return super.getY() - StaticTileLayerIntoPositionViewPosition.tiledLayer.getYP();
    }

    public override function getZ() : Int {
        return super.getZ() - StaticTileLayerIntoPositionViewPosition.tiledLayer.getZP();
    }

    public static function setTiledLayer(tiledLayer : AllBinaryTiledLayer) : Void {
        StaticTileLayerIntoPositionViewPosition.tiledLayer = tiledLayer;
    }

}

