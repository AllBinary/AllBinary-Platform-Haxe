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
import jre.io.Reader;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullReader extends Reader {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_READER = new NullReader();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_READER : NullReader;
    private static function get_NULL_READER() : NullReader { ensureJavaStaticFields(); return jvalue_NULL_READER; }
    public static var NULL_READER(get, never) : NullReader
    #else
    public static final NULL_READER : NullReader = new NullReader()
    #end
    ;
    public override function read(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.read_();
        }
        if (args.length == 3 && (args[0] == null || jre.lang.JavaObject.isArray(args[0])) && Std.isOfType(args[1], Int) && Std.isOfType(args[2], Int)) {
            return this.read_charArray_int_int(args[0], args[1], args[2]);
        }
        return super.read(...args);
    }

    // throws IOException
    public override function read_() : Int {
        return -1;
    }

    // throws IOException
    public override function read_charArray_int_int(cbuf : haxe.ds.Vector<Int>, off : Int, len : Int) : Int {
        return -1;
    }

    // throws IOException
    public override function ready() : Bool {
        return false;
    }

    // throws IOException
    public override function skip(n : haxe.Int64) : haxe.Int64 {
        return haxe.Int64.ofInt(0);
    }

    public override function close() : Void {
    }

    public function new() {
        super();
    }
}

