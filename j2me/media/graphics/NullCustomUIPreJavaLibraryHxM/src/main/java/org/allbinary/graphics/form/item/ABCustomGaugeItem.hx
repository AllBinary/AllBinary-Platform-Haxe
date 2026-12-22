// Generated Code Do Not Modify
package org.allbinary.graphics.form.item;

import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ABCustomGaugeItem extends ABCustomItem {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_GAUGE_ITEM = new ABCustomGaugeItem(StringUtil.getInstance().EMPTY_STRING, 1, 0, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_GAUGE_ITEM : ABCustomGaugeItem;
    private static function get_NULL_GAUGE_ITEM() : ABCustomGaugeItem { ensureJavaStaticFields(); return jvalue_NULL_GAUGE_ITEM; }
    public static var NULL_GAUGE_ITEM(get, never) : ABCustomGaugeItem
    #else
    public static final NULL_GAUGE_ITEM : ABCustomGaugeItem = new ABCustomGaugeItem(StringUtil.getInstance().EMPTY_STRING, 1, 0, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE)
    #end
    ;
    public function new(label : String, maxValue : Int, initialValue : Int, backgroundBasicColor : BasicColor, foregroundBasicColor : BasicColor) {
        super(label, backgroundBasicColor, foregroundBasicColor);
    }

}

