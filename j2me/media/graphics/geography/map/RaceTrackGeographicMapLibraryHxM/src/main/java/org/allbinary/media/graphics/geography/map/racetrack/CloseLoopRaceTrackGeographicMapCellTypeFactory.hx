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


#if cpp
@:cppFileCode('#include <mutex>')
#end
class CloseLoopRaceTrackGeographicMapCellTypeFactory extends RaceTrackGeographicMapCellTypeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instanceC = new CloseLoopRaceTrackGeographicMapCellTypeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instanceC : CloseLoopRaceTrackGeographicMapCellTypeFactory;
    private static function get_instanceC() : CloseLoopRaceTrackGeographicMapCellTypeFactory { ensureJavaStaticFields(); return jvalue_instanceC; }
    private static var instanceC(get, never) : CloseLoopRaceTrackGeographicMapCellTypeFactory
    #else
    private static final instanceC : CloseLoopRaceTrackGeographicMapCellTypeFactory = new CloseLoopRaceTrackGeographicMapCellTypeFactory()
    #end
    ;
    public static function getInstance() : CloseLoopRaceTrackGeographicMapCellTypeFactory {
        return CloseLoopRaceTrackGeographicMapCellTypeFactory.instanceC;
    }

    public function new() {
        super();
        this.EMPTY_CELL_TYPE = EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance().EMPTY_CELL_TYPE;
        this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE;
        this.FINISH_LINE_ROAD_CELL_TYPE = this.START_LINE_ROAD_CELL_TYPE;
    }

}

