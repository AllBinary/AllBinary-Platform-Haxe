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
package org.allbinary.logic.visual.transform.template.customizer.widgets.logo;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class LogoData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new LogoData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : LogoData;
    private static function get_instance() : LogoData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : LogoData
    #else
    private static final instance : LogoData = new LogoData()
    #end
    ;
    public static function getInstance() : LogoData {
        return LogoData.instance;
    }

    public function new() {
    }

    public final NAME : String = "LOGO_NAME";
    public final IMAGEPATH : String = "LOGO_IMAGE_PATH";
    public final IMAGEFILENAME : String = "LOGO_IMAGE_FILE_NAME";
    public final IMAGE : String = "LOGO_IMAGE";
}

