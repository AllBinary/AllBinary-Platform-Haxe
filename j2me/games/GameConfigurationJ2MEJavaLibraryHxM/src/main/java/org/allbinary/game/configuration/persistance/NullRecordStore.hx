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
package org.allbinary.game.configuration.persistance;

import javax.microedition.rms.RecordStore;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullRecordStore extends RecordStore {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_RECORD_STORE = new NullRecordStore();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_RECORD_STORE : NullRecordStore;
    private static function get_NULL_RECORD_STORE() : NullRecordStore { ensureJavaStaticFields(); return jvalue_NULL_RECORD_STORE; }
    private static function set_NULL_RECORD_STORE(v : NullRecordStore) : NullRecordStore { ensureJavaStaticFields(); return jvalue_NULL_RECORD_STORE = v; }
    public static var NULL_RECORD_STORE(get, set) : NullRecordStore
    #else
    public static var NULL_RECORD_STORE : NullRecordStore = new NullRecordStore()
    #end
    ;
    public function new() {
        super();
    }
}

