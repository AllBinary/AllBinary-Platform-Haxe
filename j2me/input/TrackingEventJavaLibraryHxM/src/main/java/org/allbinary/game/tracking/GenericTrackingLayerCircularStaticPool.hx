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

import org.allbinary.layer.AllBinaryLayerCircularPool;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GenericTrackingLayerCircularStaticPool extends AllBinaryLayerCircularPool {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new GenericTrackingLayerCircularStaticPool();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : GenericTrackingLayerCircularStaticPool;
    private static function get_SINGLETON() : GenericTrackingLayerCircularStaticPool { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static function set_SINGLETON(v : GenericTrackingLayerCircularStaticPool) : GenericTrackingLayerCircularStaticPool { ensureJavaStaticFields(); return jvalue_SINGLETON = v; }
    private static var SINGLETON(get, set) : GenericTrackingLayerCircularStaticPool
    #else
    private static var SINGLETON : GenericTrackingLayerCircularStaticPool = new GenericTrackingLayerCircularStaticPool()
    #end
    ;
    public function new() {
        super();
    }

    public static function getInstance() : GenericTrackingLayerCircularStaticPool {
        return GenericTrackingLayerCircularStaticPool.SINGLETON;
    }

}

