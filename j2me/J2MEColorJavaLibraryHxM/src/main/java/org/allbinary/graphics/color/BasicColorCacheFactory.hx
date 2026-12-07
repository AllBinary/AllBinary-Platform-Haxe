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
package org.allbinary.graphics.color;

import org.allbinary.logic.StdUtil;
import org.allbinary.util.ABHashtable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasicColorCacheFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new BasicColorCacheFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : BasicColorCacheFactory;
    private static function get_instance() : BasicColorCacheFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : BasicColorCacheFactory
    #else
    private static final instance : BasicColorCacheFactory = new BasicColorCacheFactory()
    #end
    ;
    public static function getInstance() : BasicColorCacheFactory {
        return BasicColorCacheFactory.instance;
    }

    private final hashtable : ABHashtable<Any, Any> = StdUtil.getInstance().createHashtable();
    public function new() {
    }

    public function add(basicDefaultColor : BasicColor) : Void {
        this.hashtable.put(jre.lang.JavaObject.intValue(basicDefaultColor), basicDefaultColor);
    }

    // synchronized
    public function getAndOrCreate(integer : Null<Int>) : BasicColor {
        var basicColor : BasicColor = (cast this.hashtable.get(integer) : BasicColor);
        if (basicColor == null) {
            basicColor = BasicColorFactory.getInstance().createInstance(jre.lang.JavaNumber.toInt(integer));
            this.hashtable.put(integer, basicColor);
        }
        return basicColor;
    }

}

