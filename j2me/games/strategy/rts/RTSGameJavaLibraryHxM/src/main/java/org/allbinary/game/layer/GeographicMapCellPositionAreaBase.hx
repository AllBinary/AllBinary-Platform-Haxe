/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary.game.layer;

import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.util.BasicArrayList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GeographicMapCellPositionAreaBase implements GeographicMapCellPositionAreaInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = new GeographicMapCellPositionAreaBase();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE : GeographicMapCellPositionAreaBase;
    private static function get_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE() : GeographicMapCellPositionAreaBase { ensureJavaStaticFields(); return jvalue_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE; }
    public static var NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE(get, never) : GeographicMapCellPositionAreaBase
    #else
    public static final NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE : GeographicMapCellPositionAreaBase = new GeographicMapCellPositionAreaBase()
    #end
    ;
    public function getNextSurroundingGeographicMapCellPosition() : GeographicMapCellPosition {
        throw new jre.lang.JavaException();
    }

    public function getOccupyingGeographicMapCellPositionList() : BasicArrayList {
        throw new jre.lang.JavaException();
    }

    public function getSurroundingGeographicMapCellPositionList() : BasicArrayList {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function update(geographicMapInterface : BasicGeographicMap) : Void {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

