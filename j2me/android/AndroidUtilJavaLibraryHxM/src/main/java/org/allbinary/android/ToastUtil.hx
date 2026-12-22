// Generated Code Do Not Modify
package org.allbinary.android;

import android.content.Context;
import android.view.View;
import android.widget.Toast;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.android) class ToastUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ToastUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : ToastUtil;
    private static function get_instance() : ToastUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ToastUtil
    #else
    private static final instance : ToastUtil = new ToastUtil()
    #end
    ;
    public static function getInstance() : ToastUtil {
        return ToastUtil.instance;
    }

    public function makeToast(view : View, context : Context, message : String, time : Int) : Void {
        view.post(new ToastUtil_MakeToast(context, message, time));
    }

    public function new() {
    }
}

