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
package org.allbinary.game.layer.unit;

import org.allbinary.string.CommonLabels;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class UnitWaypointStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new UnitWaypointStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : UnitWaypointStrings;
    private static function get_instance() : UnitWaypointStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : UnitWaypointStrings
    #else
    private static final instance : UnitWaypointStrings = new UnitWaypointStrings()
    #end
    ;
    public static function getInstance() : UnitWaypointStrings {
        return UnitWaypointStrings.instance;
    }

    public final PATHING : String = "Pathing";
    public final WANDERING : String = "Order?";
    public final THINKING : String = "Thinking";
    public final THINKING_ABOUT_TARGET : String = "Hmmm";
    public final TARGET : String = "Target";
    public final KILL : String = "Kill!";
    public final STOP : String = "Stop";
    public final WAYPOINT_DESTROYED_SHORT : String = "Uh Oh";
    public final WAYPOINT_DESTROYED : String = "Waypoint Destroyed";
    public final ALL_VISITED_SHORT : String = "Arrived";
    public final ALL_VISITED : String = "All Visited";
    public final ALREADY_THERE_SHORT : String = "Again?";
    public final ALREADY_THERE : String = "Already There";
    public final NEXT_PATH_NODE : String = jre.lang.JavaField.text(CommonLabels.getInstance().NEXT) + " Path Node";
    public final _ALL_VISITED_SHORT : String = " Arrived";
    public final _ALREADY_THERE_SHORT : String = " Again?";
    public final VISITED_MOST_OF_THE_PATH : String = " visited most of the path";
    public final RETURNING_AS_WAYPOINT_PATH_LIST : String = " returning as waypointPathsList was runningWaypointPathList";
    public function new() {
    }
}

