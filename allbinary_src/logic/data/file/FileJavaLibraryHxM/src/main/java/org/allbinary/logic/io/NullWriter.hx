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
import jre.io.Writer;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullWriter extends Writer {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_WRITER = new NullWriter();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_WRITER : NullWriter;
    private static function get_NULL_WRITER() : NullWriter { ensureJavaStaticFields(); return jvalue_NULL_WRITER; }
    public static var NULL_WRITER(get, never) : NullWriter
    #else
    public static final NULL_WRITER : NullWriter = new NullWriter()
    #end
    ;
    public override function write(...args : Dynamic) : Dynamic {
        if (args.length == 1 && Std.isOfType(args[0], Int)) {
            this.write_int(args[0]);
            return null;
        }
        if (args.length == 3 && (args[0] == null || jre.lang.JavaObject.isArray(args[0])) && Std.isOfType(args[1], Int) && Std.isOfType(args[2], Int)) {
            this.write_charArray_int_int(args[0], args[1], args[2]);
            return null;
        }
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], String))) {
            this.write_String(args[0]);
            return null;
        }
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], String)) && Std.isOfType(args[1], Int) && Std.isOfType(args[2], Int)) {
            this.write_String_int_int(args[0], args[1], args[2]);
            return null;
        }
        return super.write(...args);
    }

    // throws IOException
    public override function write_int(c : Int) : Void {
    }

    // throws IOException
    public override function write_charArray_int_int(cbuf : haxe.ds.Vector<Int>, off : Int, len : Int) : Void {
    }

    // throws IOException
    public override function write_String(str : String) : Void {
    }

    // throws IOException
    public override function write_String_int_int(str : String, off : Int, len : Int) : Void {
    }

    // throws IOException
    public override function flush() : Void {
    }

    // throws IOException
    public override function close() : Void {
    }

    public function new() {
        super();
    }
}

