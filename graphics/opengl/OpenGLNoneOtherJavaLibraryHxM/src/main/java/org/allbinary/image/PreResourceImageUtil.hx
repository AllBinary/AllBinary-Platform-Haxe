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
package org.allbinary.image;

import javax.microedition.khronos.opengles.GL;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PreResourceImageUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PreResourceImageUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : PreResourceImageUtil;
    private static function get_instance() : PreResourceImageUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PreResourceImageUtil
    #else
    private static final instance : PreResourceImageUtil = new PreResourceImageUtil()
    #end
    ;
    public static function getInstance() : PreResourceImageUtil {
        return PreResourceImageUtil.instance;
    }

    public function encapsulate(image : Image) : Image {
        return image;
    }

    public function updateGL(gl : GL, image : Image) : Void {
    }

    public function update(graphics : Graphics, image : Image) : Void {
    }

    public function new() {
    }
}

