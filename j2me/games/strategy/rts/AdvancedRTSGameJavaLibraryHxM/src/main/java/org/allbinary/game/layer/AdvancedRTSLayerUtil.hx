/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
package org.allbinary.game.layer;

import org.allbinary.game.layer.waypoint.WorkWaypoint;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap;
import org.allbinary.util.ABHashtable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AdvancedRTSLayerUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AdvancedRTSLayerUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AdvancedRTSLayerUtil;
    private static function get_instance() : AdvancedRTSLayerUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AdvancedRTSLayerUtil
    #else
    private static final instance : AdvancedRTSLayerUtil = new AdvancedRTSLayerUtil()
    #end
    ;
    public static function getInstance() : AdvancedRTSLayerUtil {
        return AdvancedRTSLayerUtil.instance;
    }

    public function createFakeRTSLayerHashtable(baseRaceTrackGeographicMap : BaseRaceTrackGeographicMap) : ABHashtable<Any, Any> {
        final hashtable : ABHashtable<Any, Any> = RTSLayerUtil.getInstance().createFakeRTSLayerHashtable(baseRaceTrackGeographicMap);
        hashtable.put(WorkWaypoint.ID, SmallIntegerSingletonFactory.getInstance().getAt(50));
        return hashtable;
    }

    public function new() {
    }
}

