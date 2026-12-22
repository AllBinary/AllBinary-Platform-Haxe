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
package org.allbinary.graphics.canvas.transition.progress;

import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.paint.NullPaintable;
import org.allbinary.graphics.paint.PaintableInterface;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ProgressCanvasFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_PROGRESS_FORM_SCREEN = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_PROGRESS_FORM_SCREEN : Any;
    private static function get_PROGRESS_FORM_SCREEN() : Any { ensureJavaStaticFields(); return jvalue_PROGRESS_FORM_SCREEN; }
    private static function set_PROGRESS_FORM_SCREEN(v : Any) : Any { ensureJavaStaticFields(); return jvalue_PROGRESS_FORM_SCREEN = v; }
    private static var PROGRESS_FORM_SCREEN(get, set) : Any
    #else
    private static var PROGRESS_FORM_SCREEN : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : ProgressCanvas {
        if (ProgressCanvasFactory.PROGRESS_FORM_SCREEN == NullUtil.getInstance().NULL_OBJECT) {
            ProgressCanvasFactory.PROGRESS_FORM_SCREEN = new AndroidBasicTitleProgressBar(StringUtil.getInstance().EMPTY_STRING, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return (cast ProgressCanvasFactory.PROGRESS_FORM_SCREEN : ProgressCanvas);
    }

    public static function getLazyInstance() : PaintableInterface {
        return NullPaintable.getInstance();
    }

    public function new() {
    }
}

