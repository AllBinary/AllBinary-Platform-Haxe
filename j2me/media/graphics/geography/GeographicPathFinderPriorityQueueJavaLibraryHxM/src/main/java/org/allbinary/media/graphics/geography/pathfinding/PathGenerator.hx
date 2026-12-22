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

import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory;
import org.allbinary.util.BasicArrayList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PathGenerator implements PathGeneratorInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new PathGenerator();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : PathGenerator;
    private static function get_SINGLETON() : PathGenerator { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : PathGenerator
    #else
    private static final SINGLETON : PathGenerator = new PathGenerator()
    #end
    ;
    public static function getInstance() : PathGenerator {
        return PathGenerator.SINGLETON;
    }

    public function new() {
    }

    // throws Exception
    public function init(geographicMapInterface : Any, totalPaths : Int) : Void {
    }

    // throws Exception
    public function getInstanceNoCache(geographicMapInterface : BasicGeographicMap, pathFindingInfo : PathFindingInfo, totalPaths : Int) : BasicArrayList {
        final geographicMapCellPositionBasicArrayList : BasicArrayList = this.create(geographicMapInterface, pathFindingInfo, totalPaths);
        return geographicMapCellPositionBasicArrayList;
    }

    // throws Exception
    public function createList(geographicMapInterface : BasicGeographicMap, geographicMapCellHistory : GeographicMapCellHistory, pathFindingInfo : PathFindingInfo, totalPaths : Int) : BasicArrayList {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    private function create(geographicMapInterface : BasicGeographicMap, pathFindingInfo : PathFindingInfo, totalPaths : Int) : BasicArrayList {
        final startPathFindingNodeList : BasicArrayList = pathFindingInfo.getStartPathFindingNodeList();
        final endPathFindingNodeList : BasicArrayList = pathFindingInfo.getEndPathFindingNodeList();
        final geographicPathFinderInterface : GeographicPathFinderBase = pathFindingInfo.getPathFinder();
        final geographicMapCellPositionBasicArrayList : BasicArrayList = geographicPathFinderInterface.searchTotalPath(startPathFindingNodeList, endPathFindingNodeList, totalPaths);
        return geographicMapCellPositionBasicArrayList;
    }

    // throws Exception
    public function createN(geographicMapInterface : BasicGeographicMap, pathFindingInfo : PathFindingInfo, totalPaths : Int, multipassState : MultipassState) : BasicArrayList {
        final startPathFindingNodeList : BasicArrayList = pathFindingInfo.getStartPathFindingNodeList();
        final endPathFindingNodeList : BasicArrayList = pathFindingInfo.getEndPathFindingNodeList();
        final geographicPathFinderInterface : GeographicPathFinderBase = pathFindingInfo.getPathFinder();
        final geographicMapCellPositionBasicArrayList : BasicArrayList = geographicPathFinderInterface.searchTotalPathN(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState);
        return geographicMapCellPositionBasicArrayList;
    }

    // throws Exception
    private function isValid(pathList : BasicArrayList, geographicMapCellHistory : GeographicMapCellHistory) : Bool {
        throw new jre.lang.JavaException();
    }

}

