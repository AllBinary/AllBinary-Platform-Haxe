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

import javax.microedition.rms.RecordFilter;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullRecordFilter implements RecordFilter {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_RECORD_FILTER = new NullRecordFilter();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_RECORD_FILTER : NullRecordFilter;
    private static function get_NULL_RECORD_FILTER() : NullRecordFilter { ensureJavaStaticFields(); return jvalue_NULL_RECORD_FILTER; }
    private static function set_NULL_RECORD_FILTER(v : NullRecordFilter) : NullRecordFilter { ensureJavaStaticFields(); return jvalue_NULL_RECORD_FILTER = v; }
    public static var NULL_RECORD_FILTER(get, set) : NullRecordFilter
    #else
    public static var NULL_RECORD_FILTER : NullRecordFilter = new NullRecordFilter()
    #end
    ;
    public function matches(candidate : haxe.ds.Vector<Int>) : Bool {
        return true;
    }

    public function new() {
    }
}

