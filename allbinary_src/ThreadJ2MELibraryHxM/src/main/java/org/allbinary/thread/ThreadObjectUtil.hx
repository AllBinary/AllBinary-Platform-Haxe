// Generated Code Do Not Modify
package org.allbinary.thread;

import org.allbinary.TsUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ThreadObjectUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ThreadObjectUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ThreadObjectUtil;
    private static function get_instance() : ThreadObjectUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ThreadObjectUtil
    #else
    private static final instance : ThreadObjectUtil = new ThreadObjectUtil()
    #end
    ;
    public static function getInstance() : ThreadObjectUtil {
        return ThreadObjectUtil.instance;
    }

    public final NULL_PRIORITY_RUNNABLE : PriorityRunnable = new NullPriorityRunnable();
    public function notifyObject(anyType : Any) : Void {
        jre.lang.JavaObject.notify(anyType);
    }

    // throws Exception
    public function waitObject(anyType : Any) : Void {
        jre.lang.JavaObject.wait(anyType);
    }

    // throws Exception
    public function waitObjectFor(anyType : Any, delay : haxe.Int64) : Void {
        TsUtil.getInstance().waitFor(anyType, delay);
    }

    public function processThread(runnable : Runnable) : Void {
        final thread : Thread = new Thread(runnable);
        thread.start();
    }

    public function new() {
    }
}

