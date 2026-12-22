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
package org.allbinary.emulator.device;

import javax.microedition.khronos.opengles.GL10;
import javax.microedition.lcdui.Image;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.image.opengles.OpenGLESImage;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TrueTypeFontUtil extends TrueTypeFontUtilBase {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TrueTypeFontUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : TrueTypeFontUtil;
    private static function get_instance() : TrueTypeFontUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TrueTypeFontUtil
    #else
    private static final instance : TrueTypeFontUtil = new TrueTypeFontUtil()
    #end
    ;
    public static function getInstance() : TrueTypeFontUtil {
        return TrueTypeFontUtil.instance;
    }

    public var fontImage : OpenGLESImage;
    public function new() {
        super(1);
        this.fontImage = OpenGLESImage.NULL_OPENGL_IMAGE;
    }

    public override function getAsTextureSize(textureSize : Int) : Int {
        throw new jre.lang.JavaException();
    }

    public override function getCellSize(cellSize : Int) : Int {
        throw new jre.lang.JavaException();
    }

    public function getFontBitmap(filename : String, fontSize : Int, cellSize : Int, basicColor : BasicColor) : Image {
        throw new jre.lang.JavaException();
    }

    public function saveFontAtlasAsFile() : Void {
    }

    public function getFontBitmapGL(gl : GL10, filename : String, cellSize : Int, basicColor : BasicColor) : Image {
        throw new jre.lang.JavaException();
    }

    public function getFontWidths(filename : String, fontSize : Int) : haxe.ds.Vector<Int> {
        throw new jre.lang.JavaException();
    }

}

