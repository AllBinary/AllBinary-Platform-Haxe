// Generated Code Do Not Modify
package org.allbinary.game.input;

import android.view.KeyEvent;
import org.allbinary.logic.NullUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AndroidAPI12KeyFactory extends AndroidAPI9KeyFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance12 = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance12 : Any;
    private static function get_instance12() : Any { ensureJavaStaticFields(); return jvalue_instance12; }
    private static function set_instance12(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance12 = v; }
    private static var instance12(get, set) : Any
    #else
    private static var instance12 : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getAPI12Instance() : AndroidAPI12KeyFactory {
        if (AndroidAPI12KeyFactory.instance12 == NullUtil.getInstance().NULL_OBJECT) {
            AndroidAPI12KeyFactory.instance12 = new AndroidAPI12KeyFactory();
        }
        return (cast AndroidAPI12KeyFactory.instance12 : AndroidAPI12KeyFactory);
    }

    public function new() {
        super();
        this.KEYCODE_BUTTON_1 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_1, "BUTTON 1");
        this.KEYCODE_BUTTON_10 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_10, "BUTTON 10");
        this.KEYCODE_BUTTON_11 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_11, "BUTTON 11");
        this.KEYCODE_BUTTON_12 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_12, "BUTTON 12");
        this.KEYCODE_BUTTON_13 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_13, "BUTTON 13");
        this.KEYCODE_BUTTON_14 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_14, "BUTTON 14");
        this.KEYCODE_BUTTON_15 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_15, "BUTTON 15");
        this.KEYCODE_BUTTON_16 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_16, "BUTTON 16");
        this.KEYCODE_BUTTON_2 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_2, "BUTTON 2");
        this.KEYCODE_BUTTON_3 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_3, "BUTTON 3");
        this.KEYCODE_BUTTON_4 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_4, "BUTTON 4");
        this.KEYCODE_BUTTON_5 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_5, "BUTTON 5");
        this.KEYCODE_BUTTON_6 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_6, "BUTTON 6");
        this.KEYCODE_BUTTON_7 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_7, "BUTTON 7");
        this.KEYCODE_BUTTON_8 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_8, "BUTTON 8");
        this.KEYCODE_BUTTON_9 = new AndroidGameKey(KeyEvent.KEYCODE_BUTTON_9, "BUTTON 9");
    }

}

