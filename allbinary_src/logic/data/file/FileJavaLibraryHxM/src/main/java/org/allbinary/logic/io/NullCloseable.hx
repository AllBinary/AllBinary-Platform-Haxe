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
package org.allbinary.logic.io;

import jre.io.Closeable;
import jre.io.IOException;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullCloseable implements Closeable {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_CLOSEABLE = new NullCloseable();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_CLOSEABLE : NullCloseable;
    private static function get_NULL_CLOSEABLE() : NullCloseable { ensureJavaStaticFields(); return jvalue_NULL_CLOSEABLE; }
    public static var NULL_CLOSEABLE(get, never) : NullCloseable
    #else
    public static final NULL_CLOSEABLE : NullCloseable = new NullCloseable()
    #end
    ;
    // throws IOException
    public function close() : Void {
    }

    public function new() {
    }
}

