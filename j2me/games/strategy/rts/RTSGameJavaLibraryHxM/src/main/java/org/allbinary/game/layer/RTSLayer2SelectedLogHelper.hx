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

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class RTSLayer2SelectedLogHelper extends RTSLayer2LogHelper {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instanceC = new RTSLayer2SelectedLogHelper();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil;
    #if cpp
    private static var jvalue_instanceC : RTSLayer2SelectedLogHelper;
    private static function get_instanceC() : RTSLayer2SelectedLogHelper { ensureJavaStaticFields(); return jvalue_instanceC; }
    private static var instanceC(get, never) : RTSLayer2SelectedLogHelper
    #else
    private static final instanceC : RTSLayer2SelectedLogHelper = new RTSLayer2SelectedLogHelper()
    #end
    ;
    public static function getInstance() : RTSLayer2SelectedLogHelper {
        return RTSLayer2SelectedLogHelper.instanceC;
    }

    private final TRACK_TO_FIRE_OR_MOVE : String = "trackTo:fireOrMove";
    private final BUILDING_CHASE : String = "buildingChase";
    public override function steeringUp(pathFindingLayerInterface : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Up")), this, this.TRACK_TO_FIRE_OR_MOVE);
    }

    public override function steeringFireOrStop(pathFindingLayerInterface : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Fire/All Stop")), this, this.TRACK_TO_FIRE_OR_MOVE);
    }

    public override function buildingAbove(pathFindingLayerInterface : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Above")), this, this.BUILDING_CHASE);
    }

    public override function buildingChaseLeft(pathFindingLayerInterface : PathFindingLayerInterface, angle : Int) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Left: ").appendint(angle)), this, this.BUILDING_CHASE);
    }

    public override function buildingChaseRight(pathFindingLayerInterface : PathFindingLayerInterface, angle : Int) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Right: ").appendint(angle)), this, this.BUILDING_CHASE);
    }

    public override function buildingDown(pathFindingLayerInterface : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Below")), this, this.BUILDING_CHASE);
    }

    public override function buildingChaseDown(pathFindingLayerInterface : PathFindingLayerInterface, angle : Int) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Down: ").appendint(angle)), this, this.BUILDING_CHASE);
    }

    public override function buildingChaseUp(pathFindingLayerInterface : PathFindingLayerInterface, angle : Int) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Up: ").appendint(angle)), this, this.BUILDING_CHASE);
    }

    public override function buildingLeft(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], PathFindingLayerInterface))) {
            this.buildingLeft_PathFindingLayerInterface(args[0]);
            return null;
        }
        return super.buildingLeft(...args);
    }

    public function buildingLeft_PathFindingLayerInterface(pathFindingLayerInterface : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Left")), this, this.BUILDING_CHASE);
    }

    public override function buildingRight(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], PathFindingLayerInterface))) {
            this.buildingRight_PathFindingLayerInterface(args[0]);
            return null;
        }
        return super.buildingRight(...args);
    }

    public function buildingRight_PathFindingLayerInterface(pathFindingLayerInterface : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Right")), this, this.BUILDING_CHASE);
    }

    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
    }
}

