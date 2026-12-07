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
package org.allbinary.logic.java.exception;

import jre.io.ByteArrayOutputStream;
import jre.io.PrintStream;

//ActualPlatform
#if cpp
@:cppFileCode('#include <mutex>')
#end
class ExceptionUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ExceptionUtil();
            jvalue_PRETEND_EXCEPTION = new jre.lang.JavaException("Not Really An Exception");
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ExceptionUtil;
    private static function get_instance() : ExceptionUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ExceptionUtil
    #else
    private static final instance : ExceptionUtil = new ExceptionUtil()
    #end
    ;
    public static function getInstance() : ExceptionUtil {
        return ExceptionUtil.instance;
    }

    public function new() {
    }

    #if cpp
    private static var jvalue_PRETEND_EXCEPTION : haxe.Exception;
    private static function get_PRETEND_EXCEPTION() : haxe.Exception { ensureJavaStaticFields(); return jvalue_PRETEND_EXCEPTION; }
    public static var PRETEND_EXCEPTION(get, never) : haxe.Exception
    #else
    public static final PRETEND_EXCEPTION : haxe.Exception = new jre.lang.JavaException("Not Really An Exception")
    #end
    ;
    private final NONE : String = "No Stack Trace";
    public function getStackTrace(e : haxe.Exception) : String {
        if (e != null) {
            final byteArrayOutputStream : ByteArrayOutputStream = new ByteArrayOutputStream();
            final printStream : PrintStream = new PrintStream(byteArrayOutputStream);
            printStream.println(e.details());
            final output : String = byteArrayOutputStream.toString();
            return output;
        }
        return this.NONE;
    }

}

