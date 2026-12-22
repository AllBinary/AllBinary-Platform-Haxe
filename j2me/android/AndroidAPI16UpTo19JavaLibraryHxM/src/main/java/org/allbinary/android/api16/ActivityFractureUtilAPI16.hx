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
package org.allbinary.android.api16;

import android.app.Activity;
import android.view.View;
import org.allbinary.android.api5.ActivityFractureUtilAPI5;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ActivityFractureUtilAPI16 extends ActivityFractureUtilAPI5 {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance16 = new ActivityFractureUtilAPI16();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance16 : ActivityFractureUtilAPI16;
    private static function get_instance16() : ActivityFractureUtilAPI16 { ensureJavaStaticFields(); return jvalue_instance16; }
    private static var instance16(get, never) : ActivityFractureUtilAPI16
    #else
    private static final instance16 : ActivityFractureUtilAPI16 = new ActivityFractureUtilAPI16()
    #end
    ;
    public static function getInstance() : ActivityFractureUtilAPI16 {
        return ActivityFractureUtilAPI16.instance16;
    }

    public override function setFullScreen(activity : Activity) : Void {
        final decorView : View = activity.getWindow().getDecorView();
        final visibility : Int = View.SYSTEM_UI_FLAG_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_FULLSCREEN;
        decorView.setSystemUiVisibility(visibility);
    }

    public function new() {
        super();
    }
}

