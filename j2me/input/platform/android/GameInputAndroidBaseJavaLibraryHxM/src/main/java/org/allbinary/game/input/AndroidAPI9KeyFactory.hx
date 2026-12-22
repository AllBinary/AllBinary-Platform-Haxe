// Generated Code Do Not Modify
package org.allbinary.game.input;

import android.view.KeyEvent;
import org.allbinary.logic.NullUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AndroidAPI9KeyFactory extends AndroidKeyFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : AndroidAPI9KeyFactory {
        if (AndroidAPI9KeyFactory.instance == NullUtil.getInstance().NULL_OBJECT) {
            AndroidAPI9KeyFactory.instance = new AndroidAPI9KeyFactory();
        }
        return (cast AndroidAPI9KeyFactory.instance : AndroidAPI9KeyFactory);
    }

    public function new() {
        super();
        this.KEYCODE_BUTTON_L1 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_L1, "BUTTON L1");
        this.KEYCODE_BUTTON_R1 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_R1, "BUTTON R1");
        this.KEYCODE_BUTTON_THUMBR = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_THUMBR, "BUTTON THUMBR");
        this.KEYCODE_BUTTON_THUMBL = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_THUMBL, "BUTTON THUMBL");
        this.KEYCODE_BUTTON_START = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_START, "BUTTON START");
        this.KEYCODE_BUTTON_MODE = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_MODE, "BUTTON MODE");
        this.KEYCODE_BUTTON_B = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_B, "BUTTON B");
        this.KEYCODE_BUTTON_A = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_A, "BUTTON A");
        this.KEYCODE_BUTTON_X = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_X, "BUTTON X");
        this.KEYCODE_BUTTON_Y = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_Y, "BUTTON Y");
        this.KEYCODE_BUTTON_L2 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_L2, "BUTTON L2");
        this.KEYCODE_BUTTON_R2 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_R2, "BUTTON R2");
        this.KEYCODE_BUTTON_SELECT = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_SELECT, "BUTTON SELECT");
        this.KEYCODE_BUTTON_C = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_C, "BUTTON C");
        this.KEYCODE_BUTTON_Z = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_Z, "BUTTON Z");
    }

}

