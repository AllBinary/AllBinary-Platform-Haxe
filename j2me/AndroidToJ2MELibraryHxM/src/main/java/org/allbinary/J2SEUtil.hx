/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary;

import jre.util.HashMap;
import jre.util.Map;
import jre.util.Set;

//AndroidToJ2ME
#if cpp
@:cppFileCode('#include <mutex>')
#end
class J2SEUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new J2SEUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : J2SEUtil;
    private static function get_instance() : J2SEUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : J2SEUtil
    #else
    private static final instance : J2SEUtil = new J2SEUtil()
    #end
    ;
    public static function getInstance() : J2SEUtil {
        return J2SEUtil.instance;
    }

    public function getHashMapAsArray(hashMap : HashMap<Any, Any>) : haxe.ds.Vector<Any> {
        final objectArray : haxe.ds.Vector<Any> = hashMap.keySet().toArray();
        return objectArray;
    }

    public function getMapAsArray(map : Map<Any, Any>) : haxe.ds.Vector<Any> {
        final objectArray : haxe.ds.Vector<Any> = map.keySet().toArray();
        return objectArray;
    }

    public function getSetAsArray(set : Set<String>) : haxe.ds.Vector<Any> {
        final objectArray : haxe.ds.Vector<Any> = set.toArray();
        return objectArray;
    }

    public function new() {
    }
}

