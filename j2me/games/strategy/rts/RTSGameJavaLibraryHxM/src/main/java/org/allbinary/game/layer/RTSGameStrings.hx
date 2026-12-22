/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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


#if cpp
@:cppFileCode('#include <mutex>')
#end
class RTSGameStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new RTSGameStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : RTSGameStrings;
    private static function get_instance() : RTSGameStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : RTSGameStrings
    #else
    private static final instance : RTSGameStrings = new RTSGameStrings()
    #end
    ;
    public static function getInstance() : RTSGameStrings {
        return RTSGameStrings.instance;
    }

    public final DRAG_TO_SPOT : String = "Please Drag";
    public final NOT_YOURS : String = "Not Yours";
    public final NEW_UNIT : String = "New Unit";
    public final NEW_WAYPOINT : String = "New Waypoint";
    public final BUILDING : String = "Building";
    public final UPGRADE : String = "Upgrading";
    public final DOWNGRADE : String = "Downgrading";
    public final NO_MONEY : String = "Not Enough Money";
    public final SPOT_TAKEN : String = "Spot Taken";
    public final BUILDING_COLLISION : String = "Building Collision";
    public final STRUCTURE_TO_CLOSE : String = "Building To Close";
    public final MAP_EDGE : String = "Map Edge";
    public final ROAD_COLLISION : String = "Road Collision";
    public final SELECT_BUILD_SPOT : String = "Select Build Spot";
    public final BUILD_ON_PATH : String = "Not On Path";
    public final DRAGGABLE : String = "Draggable";
    public function new() {
    }
}

