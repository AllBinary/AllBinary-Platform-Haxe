// Generated Code Do Not Modify
package org.allbinary.graphics.form.item;

import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ABStringComponent {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_STRING_COMPONENT = new ABStringComponent(BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_STRING_COMPONENT : ABStringComponent;
    private static function get_NULL_STRING_COMPONENT() : ABStringComponent { ensureJavaStaticFields(); return jvalue_NULL_STRING_COMPONENT; }
    public static var NULL_STRING_COMPONENT(get, never) : ABStringComponent
    #else
    public static final NULL_STRING_COMPONENT : ABStringComponent = new ABStringComponent(BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE)
    #end
    ;
    public function getBackgroundBasicColor() : BasicColor {
        return BasicColorFactory.getInstance().WHITE;
    }

    public function new(backgroundBasicColor : BasicColor, foregroundBasicColor : BasicColor) {
    }

    public function getForegroundBasicColor() : BasicColor {
        return BasicColorFactory.getInstance().WHITE;
    }

    public function setForegroundBasicColor(foregroundBasicColor : BasicColor) : Void {
    }

}

