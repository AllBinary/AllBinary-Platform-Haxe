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
package org.allbinary.media.graphics.geography.pathfinding;

import org.allbinary.string.CommonStrings;
import org.allbinary.util.BasicArrayList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GeographicPathFinderBase {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_GEOGRAPHIC_PATH_FINDER_BASE = new GeographicPathFinderBase();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_GEOGRAPHIC_PATH_FINDER_BASE : GeographicPathFinderBase;
    private static function get_NULL_GEOGRAPHIC_PATH_FINDER_BASE() : GeographicPathFinderBase { ensureJavaStaticFields(); return jvalue_NULL_GEOGRAPHIC_PATH_FINDER_BASE; }
    public static var NULL_GEOGRAPHIC_PATH_FINDER_BASE(get, never) : GeographicPathFinderBase
    #else
    public static final NULL_GEOGRAPHIC_PATH_FINDER_BASE : GeographicPathFinderBase = new GeographicPathFinderBase()
    #end
    ;
    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    // throws Exception
    public function searchTotalPath(startPathFindingNodeList : BasicArrayList, endPathFindingNodeList : BasicArrayList, totalPaths : Int) : BasicArrayList {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function searchTotalPathN(startPathFindingNodeList : BasicArrayList, endPathFindingNodeList : BasicArrayList, totalPaths : Int, multipassState : MultipassState) : BasicArrayList {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

