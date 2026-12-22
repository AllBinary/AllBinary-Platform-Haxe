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
package org.allbinary.globals;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class URLGLOBALS {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_urlGlobalsInterface = AppUrlGlobals.NULL_APP_URL_GLOBALS;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_urlGlobalsInterface : UrlGlobalsInterface;
    private static function get_urlGlobalsInterface() : UrlGlobalsInterface { ensureJavaStaticFields(); return jvalue_urlGlobalsInterface; }
    private static function set_urlGlobalsInterface(v : UrlGlobalsInterface) : UrlGlobalsInterface { ensureJavaStaticFields(); return jvalue_urlGlobalsInterface = v; }
    private static var urlGlobalsInterface(get, set) : UrlGlobalsInterface
    #else
    private static var urlGlobalsInterface : UrlGlobalsInterface = AppUrlGlobals.NULL_APP_URL_GLOBALS
    #end
    ;
    public static function init(urlGlobalsInterface : UrlGlobalsInterface) : Void {
        URLGLOBALS.urlGlobalsInterface = urlGlobalsInterface;
    }

    public static function isTestingMode() : Bool {
        return URLGLOBALS.urlGlobalsInterface.isTestingMode();
    }

    public static function getWebappPath() : String {
        return URLGLOBALS.urlGlobalsInterface.getWebappPath();
    }

    public static function getTestHtmlPath() : String {
        return URLGLOBALS.urlGlobalsInterface.getTestHtmlPath();
    }

    // throws Exception
    public static function getMainPath() : String {
        return URLGLOBALS.urlGlobalsInterface.getMainPath();
    }

    public function new() {
    }
}

