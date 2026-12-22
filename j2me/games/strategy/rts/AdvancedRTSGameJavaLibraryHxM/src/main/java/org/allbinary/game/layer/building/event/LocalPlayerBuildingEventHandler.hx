/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
package org.allbinary.game.layer.building.event;

import org.allbinary.game.layer.RTSLayerEvent;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.logic.util.event.EventListenerInterface;
import org.allbinary.logic.util.event.handler.BasicEventHandler;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class LocalPlayerBuildingEventHandler extends BasicEventHandler {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_eventHandler = new LocalPlayerBuildingEventHandler();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_eventHandler : LocalPlayerBuildingEventHandler;
    private static function get_eventHandler() : LocalPlayerBuildingEventHandler { ensureJavaStaticFields(); return jvalue_eventHandler; }
    private static function set_eventHandler(v : LocalPlayerBuildingEventHandler) : LocalPlayerBuildingEventHandler { ensureJavaStaticFields(); return jvalue_eventHandler = v; }
    private static var eventHandler(get, set) : LocalPlayerBuildingEventHandler
    #else
    private static var eventHandler : LocalPlayerBuildingEventHandler = new LocalPlayerBuildingEventHandler()
    #end
    ;
    public function new() {
        super();
    }

    public static function getInstance() : LocalPlayerBuildingEventHandler {
        return LocalPlayerBuildingEventHandler.eventHandler;
    }

    // throws Exception
    public override function process(eventObject : AllBinaryEventObject, eventListenerInterface : EventListenerInterface) : Void {
        final buildingEventListenerInterface : BuildingEventListenerInterface = ((cast eventListenerInterface : BuildingEventListenerInterface));
        buildingEventListenerInterface.onBuildingEvent((cast eventObject : RTSLayerEvent));
    }

}

