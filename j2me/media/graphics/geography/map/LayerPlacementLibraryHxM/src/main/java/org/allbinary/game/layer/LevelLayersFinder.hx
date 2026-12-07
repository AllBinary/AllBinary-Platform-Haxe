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
package org.allbinary.game.layer;

import jre.util.Enumeration;
import org.allbinary.layer.Layer;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.util.ABHashtable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.util.EnumerationUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class LevelLayersFinder {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new LevelLayersFinder();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : LevelLayersFinder;
    private static function get_instance() : LevelLayersFinder { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : LevelLayersFinder
    #else
    private static final instance : LevelLayersFinder = new LevelLayersFinder()
    #end
    ;
    public static function getInstance() : LevelLayersFinder {
        return LevelLayersFinder.instance;
    }

    private final enumerationUtil : EnumerationUtil = EnumerationUtil.getInstance();
    public function get(hashtable : ABHashtable<Any, Any>) : BasicArrayList {
        final smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        final list : BasicArrayList = new BasicArrayListD();
        final enumeration : Enumeration<Dynamic> = hashtable.keys();
        var layerHashtableCanBeNull : ABHashtable<Any, Any> = null;
        var integerCanBeNull : Null<Int> = null;
        var cachedIntegerCanBeNull : Null<Int> = null;
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            layerHashtableCanBeNull = (cast hashtable.get((cast this.enumerationUtil.nextElement(enumeration) : Any)) : ABHashtable<Any, Any>);
            integerCanBeNull = (cast layerHashtableCanBeNull.get((cast Layer.ID : Any)) : Null<Int>);
            cachedIntegerCanBeNull = smallIntegerSingletonFactory.getAt(jre.lang.JavaNumber.toInt(integerCanBeNull));
            if (!list.contains(cachedIntegerCanBeNull)) {
                list.add(cachedIntegerCanBeNull);
            }
        }
        return list;
    }

    public function new() {
    }
}

