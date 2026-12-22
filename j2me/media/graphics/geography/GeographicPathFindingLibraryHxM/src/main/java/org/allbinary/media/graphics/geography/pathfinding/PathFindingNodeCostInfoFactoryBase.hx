/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PathFindingNodeCostInfoFactoryBase implements PathFindingNodeCostInfoFactoryBaseInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = new PathFindingNodeCostInfoFactoryBase();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE : PathFindingNodeCostInfoFactoryBase;
    private static function get_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE() : PathFindingNodeCostInfoFactoryBase { ensureJavaStaticFields(); return jvalue_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE; }
    public static var NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE(get, never) : PathFindingNodeCostInfoFactoryBase
    #else
    public static final NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE : PathFindingNodeCostInfoFactoryBase = new PathFindingNodeCostInfoFactoryBase()
    #end
    ;
    // throws Exception
    public function create(geographicMapInterface : BasicGeographicMap, comingFromGeographicMapCellPosition : GeographicMapCellPosition, geographicMapCellPosition : GeographicMapCellPosition, costFromStart : haxe.Int64, costToEnd : haxe.Int64) : Void {
        throw new jre.lang.JavaException();
    }

    public function getTotalCost(...args : Dynamic) : Dynamic {
        if (args.length == 3) {
            return this.getTotalCost_BasicGeographicMap_GeographicMapCellPosition_GeographicMapCellPosition(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getTotalCost");
    }

    // throws Exception
    public function getTotalCost_BasicGeographicMap_GeographicMapCellPosition_GeographicMapCellPosition(geographicMapInterface : BasicGeographicMap, comingFromGeographicMapCellPosition : GeographicMapCellPosition, geographicMapCellPosition : GeographicMapCellPosition) : haxe.Int64 {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

