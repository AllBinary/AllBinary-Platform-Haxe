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
package org.allbinary.canvas;

import android.view.View;
import org.allbinary.logic.string.StringMaker;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ProfilingRefreshHelper extends AndroidGameStatistics {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ProfilingRefreshHelper();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ProfilingRefreshHelper;
    private static function get_instance() : ProfilingRefreshHelper { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ProfilingRefreshHelper
    #else
    private static final instance : ProfilingRefreshHelper = new ProfilingRefreshHelper()
    #end
    ;
    public static function getInstance() : AndroidGameStatistics {
        return ProfilingRefreshHelper.instance;
    }

    private var firstTime : Bool;
    private var bestFrameProcessingTime : Int = 0;
    private var worstFrameProcessingTime : Int = 0;
    private var frameProcessingTimeElapsed : haxe.Int64 = haxe.Int64.ofInt(0);
    public function new() {
        super();
        this.firstTime = true;
    }

    public override function initView(view : View) : Void {
        super.initView(view);
        this.frameProcessingTimeElapsed = this.getTimeDelayHelper().getStartTime();
        this.bestFrameProcessingTime = Integer.MAX_VALUE;
        this.worstFrameProcessingTime = 0;
    }

    public override function nextFrame() : Void {
        this.frameProcessingTimeElapsed = haxe.Int64.fromFloat(Date.now().getTime()) - this.frameProcessingTimeElapsed;
        if (this.firstTime != true) {
            if (this.frameProcessingTimeElapsed > haxe.Int64.ofInt(this.worstFrameProcessingTime)) {
                this.worstFrameProcessingTime = (this.frameProcessingTimeElapsed).low;
            }
            if (this.frameProcessingTimeElapsed < haxe.Int64.ofInt(this.bestFrameProcessingTime)) {
                this.bestFrameProcessingTime = (this.frameProcessingTimeElapsed).low;
            }
        } else {
            this.firstTime = false;
        }
        super.nextFrame();
    }

    public override function toString() : String {
        return Std.string(new StringMaker().append(super.toString()).append(" Worst: ").appendint(this.worstFrameProcessingTime).append(" Best: ").appendint(this.bestFrameProcessingTime));
    }

}

