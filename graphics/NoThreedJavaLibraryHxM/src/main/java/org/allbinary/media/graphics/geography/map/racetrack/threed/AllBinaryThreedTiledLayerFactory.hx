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
package org.allbinary.media.graphics.geography.map.racetrack.threed;

import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData;
import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AllBinaryThreedTiledLayerFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AllBinaryThreedTiledLayerFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AllBinaryThreedTiledLayerFactory;
    private static function get_instance() : AllBinaryThreedTiledLayerFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AllBinaryThreedTiledLayerFactory
    #else
    private static final instance : AllBinaryThreedTiledLayerFactory = new AllBinaryThreedTiledLayerFactory()
    #end
    ;
    public static function getInstance() : AllBinaryThreedTiledLayerFactory {
        return AllBinaryThreedTiledLayerFactory.instance;
    }

    // throws Exception
    public function getInstanceFor(raceTrackInfo : RaceTrackInfo, raceTrackData : RaceTrackData) : AllBinaryTiledLayer {
        throw new jre.lang.JavaException("No Threed");
    }

    public function new() {
    }
}

