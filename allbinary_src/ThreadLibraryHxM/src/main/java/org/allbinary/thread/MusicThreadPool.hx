/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

#if cpp
@:cppFileCode('#include <mutex>')
#end
class MusicThreadPool extends ThreadPool {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_THREAD_POOL = new ThreadPool("Music", 2, ThreadPool.NORMAL_PRIORITY);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_THREAD_POOL : ThreadPool;
    private static function get_THREAD_POOL() : ThreadPool { ensureJavaStaticFields(); return jvalue_THREAD_POOL; }
    private static var THREAD_POOL(get, never) : ThreadPool
    #else
    private static final THREAD_POOL : ThreadPool = new ThreadPool("Music", 2, ThreadPool.NORMAL_PRIORITY)
    #end
    ;
    public static function getInstance() : ThreadPool {
        return MusicThreadPool.THREAD_POOL;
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

