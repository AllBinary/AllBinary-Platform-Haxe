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
package org.allbinary.media.image;

import javax.microedition.lcdui.Image;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ImageCompleteUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ImageCompleteUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ImageCompleteUtil;
    private static function get_instance() : ImageCompleteUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ImageCompleteUtil
    #else
    private static final instance : ImageCompleteUtil = new ImageCompleteUtil()
    #end
    ;
    public static function getInstance() : ImageCompleteUtil {
        return ImageCompleteUtil.instance;
    }

    // throws Exception
    public function waitForImage(image : Image, name : String) : Void {
    }

    public function new() {
    }
}

