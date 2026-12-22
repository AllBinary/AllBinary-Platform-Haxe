// Generated Code Do Not Modify
package org.allbinary.graphics.form;

import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.RectangleFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.displayable.CanvasStrings;
import org.allbinary.graphics.form.item.ABCustomItem;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PaintableForm extends ABCustomForm {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_PAINTABLE_FORM = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_PAINTABLE_FORM : Any;
    private static function get_NULL_PAINTABLE_FORM() : Any { ensureJavaStaticFields(); return jvalue_NULL_PAINTABLE_FORM; }
    private static function set_NULL_PAINTABLE_FORM(v : Any) : Any { ensureJavaStaticFields(); return jvalue_NULL_PAINTABLE_FORM = v; }
    private static var NULL_PAINTABLE_FORM(get, set) : Any
    #else
    private static var NULL_PAINTABLE_FORM : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getNullPaintableForm() : PaintableForm {
        if (PaintableForm.NULL_PAINTABLE_FORM == NullUtil.getInstance().NULL_OBJECT) {
            PaintableForm.NULL_PAINTABLE_FORM = new PaintableForm(StringUtil.getInstance().EMPTY_STRING, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]), BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return (cast PaintableForm.NULL_PAINTABLE_FORM : PaintableForm);
    }

    public final canvasStrings : CanvasStrings;
    public var rectangle : Rectangle;
    public var x : Int = 0;
    public var y : Int = 0;
    public var formType : FormType;
    public function new(title : String, items : haxe.ds.Vector<ABCustomItem>, backgroundBasicColor : BasicColor, foregroundBasicColor : BasicColor) {
        super(title, items, backgroundBasicColor, foregroundBasicColor);
        this.canvasStrings = CanvasStrings.getInstance();
        this.rectangle = RectangleFactory.SINGLETON;
        this.formType = FormTypeFactory.getInstance().NULL_FORM_TYPE;
        this.setSelectedIndex(0);
    }

    public function init(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            this.init_Rectangle_FormType(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: init");
    }

    // throws Exception
    public function init_Rectangle_FormType(rectangle : Rectangle, formType : FormType) : Void {
        this.rectangle = rectangle;
        final point : GPoint = this.rectangle.getPoint();
        this.x = point.getX();
        this.y = point.getY();
        this.formType = formType;
    }

    public override function getWidth() : Int {
        return this.rectangle.getWidth();
    }

}

