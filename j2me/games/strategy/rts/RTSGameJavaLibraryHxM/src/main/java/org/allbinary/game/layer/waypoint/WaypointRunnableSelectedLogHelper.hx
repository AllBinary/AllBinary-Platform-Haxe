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
package org.allbinary.game.layer.waypoint;

import org.allbinary.game.layer.PathFindingLayerInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class WaypointRunnableSelectedLogHelper extends WaypointRunnableLogHelper {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instanceC = new WaypointRunnableSelectedLogHelper();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil;
    #if cpp
    private static var jvalue_instanceC : WaypointRunnableSelectedLogHelper;
    private static function get_instanceC() : WaypointRunnableSelectedLogHelper { ensureJavaStaticFields(); return jvalue_instanceC; }
    private static var instanceC(get, never) : WaypointRunnableSelectedLogHelper
    #else
    private static final instanceC : WaypointRunnableSelectedLogHelper = new WaypointRunnableSelectedLogHelper()
    #end
    ;
    public static function getInstance() : WaypointRunnableSelectedLogHelper {
        return WaypointRunnableSelectedLogHelper.instanceC;
    }

    private final commonStrings : CommonStrings;
    public override function start(pathFindingLayerInterface : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(pathFindingLayerInterface.getName()).append(this.commonStrings.START_RUNNABLE)), this, this.commonStrings.RUN);
    }

    public override function end(pathFindingLayerInterface : PathFindingLayerInterface) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(pathFindingLayerInterface.getName()).append(this.commonStrings.END_RUNNABLE)), this, this.commonStrings.RUN);
    }

    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
    }
}

