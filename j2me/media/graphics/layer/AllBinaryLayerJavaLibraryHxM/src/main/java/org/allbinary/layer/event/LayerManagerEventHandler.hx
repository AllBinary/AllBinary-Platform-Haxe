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
package org.allbinary.layer.event;

import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.logic.util.event.EventListenerInterface;
import org.allbinary.logic.util.event.EventStrings;
import org.allbinary.logic.util.event.handler.BasicEventHandler;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class LayerManagerEventHandler extends BasicEventHandler {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new LayerManagerEventHandler();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : LayerManagerEventHandler;
    private static function get_instance() : LayerManagerEventHandler { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : LayerManagerEventHandler) : LayerManagerEventHandler { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : LayerManagerEventHandler
    #else
    private static var instance : LayerManagerEventHandler = new LayerManagerEventHandler()
    #end
    ;
    public static function getInstance() : LayerManagerEventHandler {
        return LayerManagerEventHandler.instance;
    }

    private final list : BasicArrayList;
    public function new() {
        super();
        this.list = new BasicArrayListD();
    }

    public function addListener(layerManagerEventListener : LayerManagerEventListener) : Void {
        if (!this.list.contains(layerManagerEventListener)) {
            this.list.add(layerManagerEventListener);
        }
    }

    public override function removeAllListeners() : Void {
        this.list.clear();
        super.removeAllListeners();
    }

    public override function removeListener(eventListenerInterface : EventListenerInterface) : Void {
        this.list.remove(eventListenerInterface);
        super.removeListener(eventListenerInterface);
    }

    // throws Exception
    public override function fireEvent_AllBinaryEventObject(eventObject : AllBinaryEventObject) : Void {
        {
            var index : Int = this.list.size();
            while (--index >= 0) {
            try {
                final layerManagerEventListener : LayerManagerEventListener = (cast this.list.objectArray[index] : LayerManagerEventListener);
                layerManagerEventListener.onCreateLayerManagerEvent((cast eventObject : LayerManagerEvent));
            } catch (e : haxe.Exception) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
            }
        }
        super.fireEvent_AllBinaryEventObject(eventObject);
    }

    public final CREATE : String = "Create";
    public final DELETE : String = "Delete";
    // throws Exception
    // synchronized
    public function fireDeleteEvent(eventObject : AllBinaryEventObject) : Void {
        {
            var index : Int = this.list.size();
            while (--index >= 0) {
            try {
                final layerManagerEventListener : LayerManagerEventListener = (cast this.list.objectArray[index] : LayerManagerEventListener);
                layerManagerEventListener.onDeleteLayerManagerEvent((cast eventObject : LayerManagerEvent));
            } catch (e : haxe.Exception) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
            }
        }
        final eventListenerInterfaceList : BasicArrayList = this.eventListenerInterfaceList;
        var eventListenerInterface : EventListenerInterface = null;
        var layerManagerEventListenerInterface : LayerManagerEventListenerInterface = null;
        var listenerIndex : Int = 0;
        while (listenerIndex < eventListenerInterfaceList.size()) {
            try {
                eventListenerInterface = (cast eventListenerInterfaceList.objectArray[listenerIndex] : EventListenerInterface);
                layerManagerEventListenerInterface = ((cast eventListenerInterface : LayerManagerEventListenerInterface));
                layerManagerEventListenerInterface.onDeleteLayerManagerEvent((cast eventObject : LayerManagerEvent));
            } catch (e : haxe.Exception) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
            listenerIndex++;
        }
    }

    // throws Exception
    public override function process(eventObject : AllBinaryEventObject, eventListenerInterface : EventListenerInterface) : Void {
        final layerManagerEventListenerInterface : LayerManagerEventListenerInterface = ((cast eventListenerInterface : LayerManagerEventListenerInterface));
        layerManagerEventListenerInterface.onCreateLayerManagerEvent((cast eventObject : LayerManagerEvent));
    }

}

