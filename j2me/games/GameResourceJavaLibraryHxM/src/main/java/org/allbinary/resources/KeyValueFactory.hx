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
package org.allbinary.resources;

import org.allbinary.logic.StdUtil;
import org.allbinary.util.ABHashtable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class KeyValueFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new KeyValueFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : KeyValueFactory;
    private static function get_instance() : KeyValueFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : KeyValueFactory
    #else
    private static final instance : KeyValueFactory = new KeyValueFactory()
    #end
    ;
    public static function getInstance() : KeyValueFactory {
        return KeyValueFactory.instance;
    }

    public final MAP : ABHashtable<Any, Any> = StdUtil.getInstance().createHashtable();
    public function get(key : String) : String {
        if (!this.MAP.containsKey((cast key : Any))) {
            return key;
        }
        return (cast this.MAP.get((cast key : Any)) : String);
    }

    public function new() {
    }
}

