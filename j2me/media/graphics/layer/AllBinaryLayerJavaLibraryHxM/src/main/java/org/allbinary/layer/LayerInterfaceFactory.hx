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
package org.allbinary.layer;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.ABHashtable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.util.BasicArrayListUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class LayerInterfaceFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new LayerInterfaceFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_SINGLETON : LayerInterfaceFactory;
    private static function get_SINGLETON() : LayerInterfaceFactory { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : LayerInterfaceFactory
    #else
    private static final SINGLETON : LayerInterfaceFactory = new LayerInterfaceFactory()
    #end
    ;
    private var list : BasicArrayList = BasicArrayListUtil.getInstance().getImmutableInstance();
    public static function getInstance() : LayerInterfaceFactory {
        return LayerInterfaceFactory.SINGLETON;
    }

    public function init() : Void {
        this.list = new BasicArrayListD();
    }

    private final HASHTABLE_LABEL : String = "Hashtable: ";
    // throws Exception
    public function getNexInstance(hashtable : ABHashtable<Any, Any>, x : Int, y : Int, z : Int) : AllBinaryLayer {
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        this.logUtil.putF(Std.string(new StringMaker().append(this.HASHTABLE_LABEL).append(StringUtil.getInstance().toString(hashtable))), this, commonStrings.GET_INSTANCE);
        final typeInteger : Null<Int> = (cast hashtable.get((cast Layer.ID : Any)) : Null<Int>);
        final layerInterfaceFactoryInterface : LayerInterfaceFactoryInterface = (cast this.list.objectArray[jre.lang.JavaNumber.toInt(typeInteger) - 1] : LayerInterfaceFactoryInterface);
        return layerInterfaceFactoryInterface.getNextInstance(hashtable, x, y, z);
    }

    public function add(layerInterfaceFactoryInterface : LayerInterfaceFactoryInterface) : Void {
        this.list.add(layerInterfaceFactoryInterface);
    }

    public function new() {
    }
}

