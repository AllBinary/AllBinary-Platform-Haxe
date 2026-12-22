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
package org.allbinary.logic.communication.log;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class LogUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new LogUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : LogUtil;
    private static function get_instance() : LogUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : LogUtil
    #else
    private static final instance : LogUtil = new LogUtil()
    #end
    ;
    public static function getInstance() : LogUtil {
        return LogUtil.instance;
    }

    public function new() {
    }

    public function putL(log : Log) : Void {
        final specialMessage : String = log.getSpecialMessage();
        final anyType : Any = log.getObject();
        final functionName : String = log.getFunctionName();
        final exception : Any = log.getThrowable();
        throw new jre.lang.JavaException();
    }

    public function putF(specialMessage : String, anyType : Any, functionName : String) : Void {
        throw new jre.lang.JavaException();
    }

    public function putFS(specialMessage : String, className : String, functionName : String) : Void {
        throw new jre.lang.JavaException();
    }

    public function put(specialMessage : String, anyType : Any, functionName : String, exception : Any) : Void {
        throw new jre.lang.JavaException();
    }

}

