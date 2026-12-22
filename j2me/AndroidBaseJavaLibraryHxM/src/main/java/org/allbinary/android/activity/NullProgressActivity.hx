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
package org.allbinary.android.activity;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullProgressActivity implements ProgressActivityInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_PROGRESS_ACTIVITY = new NullProgressActivity();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_PROGRESS_ACTIVITY : NullProgressActivity;
    private static function get_NULL_PROGRESS_ACTIVITY() : NullProgressActivity { ensureJavaStaticFields(); return jvalue_NULL_PROGRESS_ACTIVITY; }
    public static var NULL_PROGRESS_ACTIVITY(get, never) : NullProgressActivity
    #else
    public static final NULL_PROGRESS_ACTIVITY : NullProgressActivity = new NullProgressActivity()
    #end
    ;
    public function runOnUiThread(action : Runnable) : Void {
    }

    public function onDismissTitleProgressBar() : Void {
    }

    public function onShowTitleProgressBar(value : Int, indeterminate : Bool) : Void {
    }

    public function onTitleProgressBarSetProgress(value : Int) : Void {
    }

    public function new() {
    }
}

