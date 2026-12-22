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
package org.allbinary.media.graphics.geography.map;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class SimpleGeographicMapCellPositionFactory implements GeographicMapCellPositionFactoryInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_GEOGRAPHIC_MAP_CELL_POSITION = new GeographicMapCellPosition(-1, -1, -1, -1, -1, -1);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_GEOGRAPHIC_MAP_CELL_POSITION : GeographicMapCellPosition;
    private static function get_NULL_GEOGRAPHIC_MAP_CELL_POSITION() : GeographicMapCellPosition { ensureJavaStaticFields(); return jvalue_NULL_GEOGRAPHIC_MAP_CELL_POSITION; }
    public static var NULL_GEOGRAPHIC_MAP_CELL_POSITION(get, never) : GeographicMapCellPosition
    #else
    public static final NULL_GEOGRAPHIC_MAP_CELL_POSITION : GeographicMapCellPosition = new GeographicMapCellPosition(-1, -1, -1, -1, -1, -1)
    #end
    ;
    public function getInstanceFor(geographicMapInterface : BasicGeographicMap, i_column : Int, i_row : Int, columns : Int, rows : Int, width : Int, height : Int) : GeographicMapCellPosition {
        return new GeographicMapCellPosition(i_column, i_row, columns, rows, width, height);
    }

    public function new() {
    }
}

