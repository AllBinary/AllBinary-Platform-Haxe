// Generated Code Do Not Modify
package org.allbinary.graphics.form.item;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Screen;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ABCustomItem {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_CUSTOM_ITEM = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_CUSTOM_ITEM : Any;
    private static function get_NULL_CUSTOM_ITEM() : Any { ensureJavaStaticFields(); return jvalue_NULL_CUSTOM_ITEM; }
    private static function set_NULL_CUSTOM_ITEM(v : Any) : Any { ensureJavaStaticFields(); return jvalue_NULL_CUSTOM_ITEM = v; }
    public static var NULL_CUSTOM_ITEM(get, set) : Any
    #else
    public static var NULL_CUSTOM_ITEM : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getNullInstance() : ABCustomItem {
        if (ABCustomItem.NULL_CUSTOM_ITEM == NullUtil.getInstance().NULL_OBJECT) {
            ABCustomItem.NULL_CUSTOM_ITEM = new ABCustomItem(StringUtil.getInstance().EMPTY_STRING, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return (cast ABCustomItem.NULL_CUSTOM_ITEM : ABCustomItem);
    }

    public function new(label : String, backgroundBasicColor : BasicColor, foregroundBasicColor : BasicColor) {
    }

    public function setOwner(owner : Screen) : Void {
    }

    public function paintXY(graphics : Graphics, x : Int, y : Int) : Void {
    }

    public function paintUnselected(graphics : Graphics, x : Int, y : Int) : Void {
    }

    public function isFocusable() : Bool {
        return false;
    }

    public function getLabel() : String {
        return StringUtil.getInstance().EMPTY_STRING;
    }

    public function setLabel(label : String) : Void {
    }

    public function getHeight() : Int {
        return 0;
    }

    public function setHeight(height : Int) : Void {
    }

    public function getValue() : Float {
        return 0.0;
    }

    public function setValue(value : Float) : Void {
    }

    public function getMinimumWidth() : Int {
        return 0;
    }

    public function getMinimumHeight() : Int {
        return 0;
    }

    public function preMeasurement(graphics : Graphics) : Void {
    }

}

