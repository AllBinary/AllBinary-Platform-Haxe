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
package org.allbinary.logic.visual.theme;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class ThemeData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ThemeData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ThemeData;
    private static function get_instance() : ThemeData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ThemeData
    #else
    private static final instance : ThemeData = new ThemeData()
    #end
    ;
    public static function getInstance() : ThemeData {
        return ThemeData.instance;
    }

    public function new() {
    }

    public final NAME : String = "THEME_NAME";
    public final PATH : String = "THEME_PATH";
    public final PREVIEW_IMAGE_NAME : String = "THEME_PREVIEW_IMAGE_NAME";
    public final PREVIEW_IMAGE_PATH : String = "THEME_PREVIEW_IMAGE_PATH";
}

