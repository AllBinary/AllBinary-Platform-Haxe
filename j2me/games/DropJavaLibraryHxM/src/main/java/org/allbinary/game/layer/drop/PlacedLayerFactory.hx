// Generated Code Do Not Modify
package org.allbinary.game.layer.drop;

import org.allbinary.layer.AllBinaryLayerFactoryInterface;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.util.BasicArrayListUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PlacedLayerFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PlacedLayerFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : PlacedLayerFactory;
    private static function get_instance() : PlacedLayerFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PlacedLayerFactory
    #else
    private static final instance : PlacedLayerFactory = new PlacedLayerFactory()
    #end
    ;
    private final list : BasicArrayList = new BasicArrayListD();
    public function new() {
    }

    public function clear() : Void {
        this.list.clear();
    }

    public static function getInstance() : PlacedLayerFactory {
        return PlacedLayerFactory.instance;
    }

    public function getSize() : Int {
        return this.list.size();
    }

    private final basicArrayListUtil : BasicArrayListUtil = BasicArrayListUtil.getInstance();
    public function getRandomInstance() : AllBinaryLayerFactoryInterface {
        return (cast this.basicArrayListUtil.getRandom(this.list) : AllBinaryLayerFactoryInterface);
    }

    public function add(layerInterfaceFactoryInterface : AllBinaryLayerFactoryInterface) : Void {
        this.list.add(layerInterfaceFactoryInterface);
    }

}

