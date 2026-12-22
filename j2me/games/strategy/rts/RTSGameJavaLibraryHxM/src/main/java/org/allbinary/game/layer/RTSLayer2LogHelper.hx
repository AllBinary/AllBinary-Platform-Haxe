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
package org.allbinary.game.layer;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class RTSLayer2LogHelper {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new RTSLayer2LogHelper();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : RTSLayer2LogHelper;
    private static function get_instance() : RTSLayer2LogHelper { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : RTSLayer2LogHelper
    #else
    private static final instance : RTSLayer2LogHelper = new RTSLayer2LogHelper()
    #end
    ;
    public static function getInstance() : RTSLayer2LogHelper {
        return RTSLayer2LogHelper.instance;
    }

    public function steeringUp(pathFindingLayerInterface : PathFindingLayerInterface) : Void {
    }

    public function steeringFireOrStop(pathFindingLayerInterface : PathFindingLayerInterface) : Void {
    }

    public function buildingAbove(pathFindingLayerInterface : PathFindingLayerInterface) : Void {
    }

    public function buildingChaseLeft(pathFindingLayerInterface : PathFindingLayerInterface, angle : Int) : Void {
    }

    public function buildingChaseRight(pathFindingLayerInterface : PathFindingLayerInterface, angle : Int) : Void {
    }

    public function buildingDown(pathFindingLayerInterface : PathFindingLayerInterface) : Void {
    }

    public function buildingChaseDown(pathFindingLayerInterface : PathFindingLayerInterface, angle : Int) : Void {
    }

    public function buildingChaseUp(pathFindingLayerInterface : PathFindingLayerInterface, angle : Int) : Void {
    }

    public function buildingLeft(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            this.buildingLeft_();
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: buildingLeft");
    }

    public function buildingLeft_() : Void {
    }

    public function buildingRight(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            this.buildingRight_();
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: buildingRight");
    }

    public function buildingRight_() : Void {
    }

    public function new() {
    }
}

