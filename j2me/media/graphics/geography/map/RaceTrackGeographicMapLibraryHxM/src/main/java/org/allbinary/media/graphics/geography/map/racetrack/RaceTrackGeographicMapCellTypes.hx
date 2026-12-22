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
class RaceTrackGeographicMapCellTypes {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new RaceTrackGeographicMapCellTypes();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : RaceTrackGeographicMapCellTypes;
    private static function get_instance() : RaceTrackGeographicMapCellTypes { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : RaceTrackGeographicMapCellTypes
    #else
    private static final instance : RaceTrackGeographicMapCellTypes = new RaceTrackGeographicMapCellTypes()
    #end
    ;
    public static function getInstance() : RaceTrackGeographicMapCellTypes {
        return RaceTrackGeographicMapCellTypes.instance;
    }

    public final BOTTOM_LEFT_TURN_ROAD_CELL_TYPE : RaceTrackGeographicMapCellType;
    public final BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE : RaceTrackGeographicMapCellType;
    public final TOP_LEFT_TURN_ROAD_CELL_TYPE : RaceTrackGeographicMapCellType;
    public final TOP_RIGHT_TURN_ROAD_CELL_TYPE : RaceTrackGeographicMapCellType;
    public final HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE : RaceTrackGeographicMapCellType;
    public final VERTICAL_STRAIGHT_ROAD_CELL_TYPE : RaceTrackGeographicMapCellType;
    public final START_LINE_ROAD_CELL_TYPE : RaceTrackGeographicMapCellType;
    public final DEFAULT_FINISH_LINE_ROAD_CELL_TYPE : RaceTrackGeographicMapCellType;
    public function new() {
        this.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = new RaceTrackGeographicMapCellType("Bottom Left Turn", 1, 1, 0);
        this.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = new RaceTrackGeographicMapCellType("Bottom Right Turn", 2, 1, 0);
        this.TOP_LEFT_TURN_ROAD_CELL_TYPE = new RaceTrackGeographicMapCellType("Top Left Turn", 3, 1, 0);
        this.TOP_RIGHT_TURN_ROAD_CELL_TYPE = new RaceTrackGeographicMapCellType("Top Right Turne", 4, 1, 0);
        this.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = new RaceTrackGeographicMapCellType("Horizontal Straight", 5, 1, 0);
        this.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = new RaceTrackGeographicMapCellType("Vertical Straight", 6, 1, 0);
        this.START_LINE_ROAD_CELL_TYPE = new RaceTrackGeographicMapCellType("Start Line", 7, 1, 0);
        this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = new RaceTrackGeographicMapCellType("Finish Line", 8, 1, 0);
    }

}

