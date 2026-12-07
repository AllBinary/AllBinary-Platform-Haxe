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
package org.allbinary.game.ag.layer.pickup.points;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class PointsResources {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new PointsResources();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : PointsResources;
    private static function get_SINGLETON() : PointsResources { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : PointsResources
    #else
    private static final SINGLETON : PointsResources = new PointsResources()
    #end
    ;
    public var RESOURCE : String = "points_drop_20_by_20.png";
    public var RESOURCE_2 : String = "points_2_drop_20_by_20.png";
    public var RESOURCE_3 : String = "points_3_drop_20_by_20.png";
    public var RESOURCE_4 : String = "points_4_drop_20_by_20.png";
    public function new() {
    }

    public static function getInstance() : PointsResources {
        return PointsResources.SINGLETON;
    }

}

