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
package org.allbinary.thread;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;

//This is mainly for network communications.
#if cpp
@:cppFileCode('#include <mutex>')
#end
class SecondaryThreadPool extends ThreadPool {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new SecondaryThreadPool("Secondary", 1, ThreadPool.NORMAL_PRIORITY);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ThreadPool;
    private static function get_instance() : ThreadPool { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ThreadPool
    #else
    private static final instance : ThreadPool = new SecondaryThreadPool("Secondary", 1, ThreadPool.NORMAL_PRIORITY)
    #end
    ;
    public static function getInstance() : ThreadPool {
        return SecondaryThreadPool.instance;
    }

    public function new(poolName : String, numThreads : Int, priority : Int) {
        super(poolName, numThreads, priority);
    }

    public override function runTask(task : Runnable) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(StringUtil.getInstance().toString(task)).appendlong(haxe.Int64.fromFloat(Date.now().getTime()))), this, this.threadPoolStrings.ADD_TASK);
        super.runTask(task);
    }

    public override function startTask(task : Runnable) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(this.threadPoolStrings.START_TASK).append(StringUtil.getInstance().toString(task)).appendlong(haxe.Int64.fromFloat(Date.now().getTime()))), this, this.commonStrings.RUN);
    }

    public override function completedTask(task : Runnable) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(this.threadPoolStrings.COMPLETE_TASK).append(StringUtil.getInstance().toString(task)).appendlong(haxe.Int64.fromFloat(Date.now().getTime()))), this, this.commonStrings.RUN);
    }

}

