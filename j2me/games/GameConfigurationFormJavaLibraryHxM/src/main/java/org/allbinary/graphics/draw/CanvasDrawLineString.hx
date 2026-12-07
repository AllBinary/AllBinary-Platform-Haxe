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
package org.allbinary.graphics.draw;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.graphics.font.MyFontProcessor;
import org.allbinary.graphics.font.UpdateMyFontInterface;
import org.allbinary.graphics.font.UpdateMyFontProcessor;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class CanvasDrawLineString implements UpdateMyFontInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_CANVAS_DRAW_LINE_STRING = new CanvasDrawLineString(0, 0);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_CANVAS_DRAW_LINE_STRING : CanvasDrawLineString;
    private static function get_NULL_CANVAS_DRAW_LINE_STRING() : CanvasDrawLineString { ensureJavaStaticFields(); return jvalue_NULL_CANVAS_DRAW_LINE_STRING; }
    public static var NULL_CANVAS_DRAW_LINE_STRING(get, never) : CanvasDrawLineString
    #else
    public static final NULL_CANVAS_DRAW_LINE_STRING : CanvasDrawLineString = new CanvasDrawLineString(0, 0)
    #end
    ;
    private final drawStringUtil : DrawStringUtil = DrawStringUtil.getInstance();
    private var myFontProcessor : MyFontProcessor;
    private var x : Int;
    private var y : Int;
    private var fontHeight : Int = 0;
    public function new(x : Int, y : Int) {
        this.myFontProcessor = new UpdateMyFontProcessor(this);
        this.x = x;
        this.y = y;
    }

    public function updateMeasurement(graphics : Graphics) : Void {
        final font : Font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
    }

    public function paint(graphics : Graphics, string : String, line : Int) : Void {
        this.myFontProcessor.process(graphics);
        this.drawStringUtil.drawCenterString(graphics, string, 0, string.length, this.x, this.y + (line * this.fontHeight));
    }

}

