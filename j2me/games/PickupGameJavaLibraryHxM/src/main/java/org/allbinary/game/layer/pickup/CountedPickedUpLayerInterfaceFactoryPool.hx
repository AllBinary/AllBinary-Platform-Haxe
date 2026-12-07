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
package org.allbinary.game.layer.pickup;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class CountedPickedUpLayerInterfaceFactoryPool {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new CountedPickedUpLayerInterfaceFactoryPool();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : CountedPickedUpLayerInterfaceFactoryPool;
    private static function get_SINGLETON() : CountedPickedUpLayerInterfaceFactoryPool { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static function set_SINGLETON(v : CountedPickedUpLayerInterfaceFactoryPool) : CountedPickedUpLayerInterfaceFactoryPool { ensureJavaStaticFields(); return jvalue_SINGLETON = v; }
    private static var SINGLETON(get, set) : CountedPickedUpLayerInterfaceFactoryPool
    #else
    private static var SINGLETON : CountedPickedUpLayerInterfaceFactoryPool = new CountedPickedUpLayerInterfaceFactoryPool()
    #end
    ;
    private var list : BasicArrayList;
    public function new() {
        this.list = new BasicArrayListD();
    }

    public function getList() : BasicArrayList {
        return this.list;
    }

    public static function getInstance() : CountedPickedUpLayerInterfaceFactoryPool {
        return CountedPickedUpLayerInterfaceFactoryPool.SINGLETON;
    }

    public static function init() : Void {
        CountedPickedUpLayerInterfaceFactoryPool.SINGLETON = new CountedPickedUpLayerInterfaceFactoryPool();
    }

}

