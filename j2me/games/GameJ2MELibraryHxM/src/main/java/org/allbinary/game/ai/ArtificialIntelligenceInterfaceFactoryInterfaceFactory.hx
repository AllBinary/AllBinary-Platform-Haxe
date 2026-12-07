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
package org.allbinary.game.ai;

import org.allbinary.util.ABHashtable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.util.BasicArrayListUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ArtificialIntelligenceInterfaceFactoryInterfaceFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new ArtificialIntelligenceInterfaceFactoryInterfaceFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : ArtificialIntelligenceInterfaceFactoryInterfaceFactory;
    private static function get_SINGLETON() : ArtificialIntelligenceInterfaceFactoryInterfaceFactory { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static function set_SINGLETON(v : ArtificialIntelligenceInterfaceFactoryInterfaceFactory) : ArtificialIntelligenceInterfaceFactoryInterfaceFactory { ensureJavaStaticFields(); return jvalue_SINGLETON = v; }
    private static var SINGLETON(get, set) : ArtificialIntelligenceInterfaceFactoryInterfaceFactory
    #else
    private static var SINGLETON : ArtificialIntelligenceInterfaceFactoryInterfaceFactory = new ArtificialIntelligenceInterfaceFactoryInterfaceFactory()
    #end
    ;
    private var list : BasicArrayList = BasicArrayListUtil.getInstance().getImmutableInstance();
    public function clear() : Void {
        this.list = new BasicArrayListD();
    }

    public static function getInstance() : ArtificialIntelligenceInterfaceFactoryInterfaceFactory {
        return ArtificialIntelligenceInterfaceFactoryInterfaceFactory.SINGLETON;
    }

    public function getInstanceFromCollection(hashtable : ABHashtable<Any, Any>) : ArtificialIntelligenceInterfaceFactoryInterface {
        final typeInteger : Null<Int> = (cast hashtable.get((cast BasicAI.ID : Any)) : Null<Int>);
        var type : Int = jre.lang.JavaNumber.toInt(typeInteger);
        final artificialIntelligenceInterfaceFactoryInterface : ArtificialIntelligenceInterfaceFactoryInterface = (cast this.list.objectArray[type - 1] : ArtificialIntelligenceInterfaceFactoryInterface);
        return artificialIntelligenceInterfaceFactoryInterface;
    }

    public function add(artificialIntelligenceInterfaceFactoryInterface : ArtificialIntelligenceInterfaceFactoryInterface) : Void {
        this.list.add(artificialIntelligenceInterfaceFactoryInterface);
    }

    public function new() {
    }
}

