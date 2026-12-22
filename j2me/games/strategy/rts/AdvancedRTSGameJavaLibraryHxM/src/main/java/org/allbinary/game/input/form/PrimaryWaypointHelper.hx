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

import org.allbinary.game.layer.NullPathFindingLayer;
import org.allbinary.game.layer.PathFindingLayerInterface;
import org.allbinary.game.layer.waypoint.WaypointLayer;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PrimaryWaypointHelper {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PrimaryWaypointHelper();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : PrimaryWaypointHelper;
    private static function get_instance() : PrimaryWaypointHelper { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PrimaryWaypointHelper
    #else
    private static final instance : PrimaryWaypointHelper = new PrimaryWaypointHelper()
    #end
    ;
    public static function getInstance() : PrimaryWaypointHelper {
        return PrimaryWaypointHelper.instance;
    }

    private var waypointLayer : PathFindingLayerInterface = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
    public function new() {
    }

    public function getWaypointLayer() : PathFindingLayerInterface {
        return this.waypointLayer;
    }

    public function setWaypointLayer(waypointLayer : WaypointLayer) : Void {
        this.waypointLayer = waypointLayer;
    }

}

