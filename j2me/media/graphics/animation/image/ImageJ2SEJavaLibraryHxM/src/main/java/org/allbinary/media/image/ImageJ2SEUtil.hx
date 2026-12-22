/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

//import java.awt.Color;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ImageJ2SEUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ImageJ2SEUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ImageJ2SEUtil;
    private static function get_instance() : ImageJ2SEUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ImageJ2SEUtil
    #else
    private static final instance : ImageJ2SEUtil = new ImageJ2SEUtil()
    #end
    ;
    public static function getInstance() : ImageJ2SEUtil {
        return ImageJ2SEUtil.instance;
    }

    public final TRANSPARENT_COLOR : Color = new Color(0, 0, 0, 0);
    public function new() {
    }
}

