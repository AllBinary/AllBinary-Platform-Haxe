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

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GeographicMapCellTypeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GeographicMapCellTypeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : GeographicMapCellTypeFactory;
    private static function get_instance() : GeographicMapCellTypeFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GeographicMapCellTypeFactory
    #else
    private static final instance : GeographicMapCellTypeFactory = new GeographicMapCellTypeFactory()
    #end
    ;
    public static function getInstance() : GeographicMapCellTypeFactory {
        return GeographicMapCellTypeFactory.instance;
    }

    private final geographicMapCellTypeArray : haxe.ds.Vector<GeographicMapCellType> = haxe.ds.Vector.fromArrayCopy([for (index in 0...512) null]);
    public function get(type : Int) : GeographicMapCellType {
        return this.geographicMapCellTypeArray[type];
    }

    public function getGeographicMapCellTypeArray() : haxe.ds.Vector<GeographicMapCellType> {
        return this.geographicMapCellTypeArray;
    }

    public function getStartType() : Int {
        throw new jre.lang.JavaException();
    }

    public function getEndType() : Int {
        throw new jre.lang.JavaException();
    }

    public function getEmptyType() : Int {
        throw new jre.lang.JavaException();
    }

    public function isPath(cellType : GeographicMapCellType) : Bool {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

