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
package org.platform;

import org.allbinary.logic.StdUtil;
import org.allbinary.util.ABHashtable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ThreedObjResources {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ThreedObjResources();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ThreedObjResources;
    private static function get_instance() : ThreedObjResources { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ThreedObjResources
    #else
    private static final instance : ThreedObjResources = new ThreedObjResources()
    #end
    ;
    public static function getInstance() : ThreedObjResources {
        return ThreedObjResources.instance;
    }

    public final hashtable : ABHashtable<Any, Any> = StdUtil.getInstance().createHashtable();
    public function get(resourceName : String) : String {
        final resourceName2 : String = (cast this.hashtable.get(resourceName) : String);
        if (resourceName2 != null) {
            return resourceName2;
        }
        return resourceName;
    }

    public function new() {
    }
}

