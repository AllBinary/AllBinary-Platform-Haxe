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

import android.view.View;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullKeyInputViewComposite implements KeyInputViewCompositeInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_KEY_INPUT_VIEW_COMPOSITE = new NullKeyInputViewComposite();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_KEY_INPUT_VIEW_COMPOSITE : NullKeyInputViewComposite;
    private static function get_NULL_KEY_INPUT_VIEW_COMPOSITE() : NullKeyInputViewComposite { ensureJavaStaticFields(); return jvalue_NULL_KEY_INPUT_VIEW_COMPOSITE; }
    public static var NULL_KEY_INPUT_VIEW_COMPOSITE(get, never) : NullKeyInputViewComposite
    #else
    public static final NULL_KEY_INPUT_VIEW_COMPOSITE : NullKeyInputViewComposite = new NullKeyInputViewComposite()
    #end
    ;
    public function setKeyInputView(keyInputView : View) : Void {
    }

    public function getRootView() : View {
        throw new jre.lang.JavaException();
    }

    public function getView() : View {
        throw new jre.lang.JavaException();
    }

    public function runOnUiThread(action : Runnable) : Void {
    }

    public function new() {
    }
}

