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

import jre.io.IOException;
import jre.io.OutputStream;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullOutputStream extends OutputStream {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_OUTPUT_STREAM = new NullOutputStream();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_OUTPUT_STREAM : NullOutputStream;
    private static function get_NULL_OUTPUT_STREAM() : NullOutputStream { ensureJavaStaticFields(); return jvalue_NULL_OUTPUT_STREAM; }
    public static var NULL_OUTPUT_STREAM(get, never) : NullOutputStream
    #else
    public static final NULL_OUTPUT_STREAM : NullOutputStream = new NullOutputStream()
    #end
    ;
    public override function write(...args : Dynamic) : Dynamic {
        if (args.length == 1 && Std.isOfType(args[0], Int)) {
            this.write_int(args[0]);
            return null;
        }
        if (args.length == 3 && (args[0] == null || jre.lang.JavaObject.isArray(args[0])) && Std.isOfType(args[1], Int) && Std.isOfType(args[2], Int)) {
            this.write_byteArray_int_int(args[0], args[1], args[2]);
            return null;
        }
        return super.write(...args);
    }

    // throws IOException
    public override function write_int(b : Int) : Void {
    }

    // throws IOException
    public override function write_byteArray_int_int(b : haxe.ds.Vector<Int>, off : Int, len : Int) : Void {
    }

    public override function close() : Void {
    }

    public function new() {
        super();
    }
}

