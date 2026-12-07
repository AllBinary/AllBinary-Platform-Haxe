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
package org.allbinary.game.layer.drop;

import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.util.BasicArrayListUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class DropLayerFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_DROP_LAYER_FACTORY = new DropLayerFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_DROP_LAYER_FACTORY : DropLayerFactory;
    private static function get_DROP_LAYER_FACTORY() : DropLayerFactory { ensureJavaStaticFields(); return jvalue_DROP_LAYER_FACTORY; }
    private static var DROP_LAYER_FACTORY(get, never) : DropLayerFactory
    #else
    private static final DROP_LAYER_FACTORY : DropLayerFactory = new DropLayerFactory()
    #end
    ;
    private final list : BasicArrayList = new BasicArrayListD();
    public function new() {
    }

    public function clear() : Void {
        this.list.clear();
    }

    public static function getInstance() : DropLayerFactory {
        return DropLayerFactory.DROP_LAYER_FACTORY;
    }

    public function getSize() : Int {
        return this.list.size();
    }

    private final basicArrayListUtil : BasicArrayListUtil = BasicArrayListUtil.getInstance();
    public function getRandomInstance() : PickedUpLayerInterfaceFactoryInterface {
        return (cast this.basicArrayListUtil.getRandom(this.list) : PickedUpLayerInterfaceFactoryInterface);
    }

    public function add(layerInterfaceFactoryInterface : PickedUpLayerInterfaceFactoryInterface) : Void {
        this.list.add(layerInterfaceFactoryInterface);
    }

    public function getList() : BasicArrayList {
        return this.list;
    }

}

