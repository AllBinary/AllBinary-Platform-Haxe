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
package org.allbinary.media.graphics.geography.map.topview;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasicTopViewGeographicMapStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new BasicTopViewGeographicMapStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : BasicTopViewGeographicMapStrings;
    private static function get_instance() : BasicTopViewGeographicMapStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : BasicTopViewGeographicMapStrings
    #else
    private static final instance : BasicTopViewGeographicMapStrings = new BasicTopViewGeographicMapStrings()
    #end
    ;
    public static function getInstance() : BasicTopViewGeographicMapStrings {
        return BasicTopViewGeographicMapStrings.instance;
    }

    public final DEFAULT : String = "Default";
    public final OTHER : String = "Other";
    public final WALL : String = "Wall";
    public final OFF_MAP : String = "OffMap";
    public final FLOOR : String = "Floor";
    public final DOOR : String = "Door";
    public final STAIRS_UP : String = "StairsUp";
    public final STAIRS_DOWN : String = "StairsDown";
    public function new() {
    }
}

