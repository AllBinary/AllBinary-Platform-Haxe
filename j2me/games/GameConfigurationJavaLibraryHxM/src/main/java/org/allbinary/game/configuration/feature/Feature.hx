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
package org.allbinary.game.configuration.feature;

import org.allbinary.game.configuration.event.ChangedGameFeatureListener;
import org.allbinary.logic.StdUtil;
import org.allbinary.util.ABHashtable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class Feature {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_hashtable = StdUtil.getInstance().createHashtable();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_hashtable : ABHashtable<Any, Any>;
    private static function get_hashtable() : ABHashtable<Any, Any> { ensureJavaStaticFields(); return jvalue_hashtable; }
    private static function set_hashtable(v : ABHashtable<Any, Any>) : ABHashtable<Any, Any> { ensureJavaStaticFields(); return jvalue_hashtable = v; }
    private static var hashtable(get, set) : ABHashtable<Any, Any>
    #else
    private static var hashtable : ABHashtable<Any, Any> = StdUtil.getInstance().createHashtable()
    #end
    ;
    private final name : String;
    public function new(name : String) {
        this.name = name;
        Feature.add(name, this);
        ChangedGameFeatureListener.getInstance().add(this);
    }

    public static function getInstance(name : String) : Feature {
        return (cast Feature.hashtable.get(name) : Feature);
    }

    private static function add(name : String, gameFeature : Feature) : Void {
        Feature.hashtable.put(name, gameFeature);
    }

    public function toString() : String {
        return this.getName();
    }

    public function getName() : String {
        return this.name;
    }

}

