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

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GeographicMapCellType {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_GEOGRAPHIC_MAP_CELL_TYPE = new GeographicMapCellType(Integer.MIN_VALUE, 0);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public static final NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY : haxe.ds.Vector<GeographicMapCellType> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    #if cpp
    private static var jvalue_NULL_GEOGRAPHIC_MAP_CELL_TYPE : GeographicMapCellType;
    private static function get_NULL_GEOGRAPHIC_MAP_CELL_TYPE() : GeographicMapCellType { ensureJavaStaticFields(); return jvalue_NULL_GEOGRAPHIC_MAP_CELL_TYPE; }
    public static var NULL_GEOGRAPHIC_MAP_CELL_TYPE(get, never) : GeographicMapCellType
    #else
    public static final NULL_GEOGRAPHIC_MAP_CELL_TYPE : GeographicMapCellType = new GeographicMapCellType(Integer.MIN_VALUE, 0)
    #end
    ;
    public final logUtil : LogUtil = LogUtil.getInstance();
    private final type : Int;
    public function new(type : Int, reset : Int) {
        this.type = type;
        if (type != Integer.MIN_VALUE) {
            final geographicMapCellTypeFactory : GeographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
            final geographicMapCellTypeArray : haxe.ds.Vector<GeographicMapCellType> = geographicMapCellTypeFactory.getGeographicMapCellTypeArray();
            if (geographicMapCellTypeArray[type] == null || reset == 1) {
                geographicMapCellTypeArray[type] = this;
            } else {
                if (reset != -1) {
                    throw new jre.lang.JavaException();
                }
            }
        }
    }

    public function getType() : Int {
        return this.type;
    }

    public function toString() : String {
        return Std.string(SmallIntegerSingletonFactory.getInstance().getAt(this.type));
    }

}

