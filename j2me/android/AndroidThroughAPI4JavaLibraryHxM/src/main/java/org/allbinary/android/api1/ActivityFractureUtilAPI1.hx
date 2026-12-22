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
package org.allbinary.android.api1;

import org.allbinary.android.ActivityFractureUtil;
import android.app.Activity;
import android.view.WindowManager;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ActivityFractureUtilAPI1 extends ActivityFractureUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ActivityFractureUtilAPI1();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ActivityFractureUtilAPI1;
    private static function get_instance() : ActivityFractureUtilAPI1 { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ActivityFractureUtilAPI1
    #else
    private static final instance : ActivityFractureUtilAPI1 = new ActivityFractureUtilAPI1()
    #end
    ;
    public static function getInstance() : ActivityFractureUtilAPI1 {
        return ActivityFractureUtilAPI1.instance;
    }

    // throws Exception
    public override function process(activity : Activity) : Void {
    }

    public override function setFullScreen(activity : Activity) : Void {
        activity.getWindow().setFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN, WindowManager.LayoutParams.FLAG_FULLSCREEN);
    }

    public function new() {
        super();
    }
}

