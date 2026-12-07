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
package org.allbinary.game.tracking;

import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.logic.util.event.AllBinaryEventCircularPool;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TrackingEventCircularStaticPool {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TrackingEventCircularStaticPool();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : TrackingEventCircularStaticPool;
    private static function get_instance() : TrackingEventCircularStaticPool { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : TrackingEventCircularStaticPool) : TrackingEventCircularStaticPool { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : TrackingEventCircularStaticPool
    #else
    private static var instance : TrackingEventCircularStaticPool = new TrackingEventCircularStaticPool()
    #end
    ;
    public static function getInstance() : TrackingEventCircularStaticPool {
        return TrackingEventCircularStaticPool.instance;
    }

    private var EVENT_POOL : AllBinaryEventCircularPool = new AllBinaryEventCircularPool(20);
    public function init() : Void {
        this.EVENT_POOL.initAllBinaryEventCircularPool(new TrackingEventFactory());
    }

    // throws Exception
    // synchronized
    public function getNextInstance(layerInterface : AllBinaryLayer) : TrackingEvent {
        var trackingEvent : TrackingEvent = (cast this.EVENT_POOL.getNextInstance() : TrackingEvent);
        trackingEvent.setLayerInterfaceForCircularStaticPool(layerInterface);
        return trackingEvent;
    }

    public function new() {
    }
}

