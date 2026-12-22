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

import org.allbinary.logic.string.StringUtil;

//implements
#if cpp
@:cppFileCode('#include <mutex>')
#end
class AppUrlGlobals extends UrlGlobalsInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_APP_URL_GLOBALS = new AppUrlGlobals();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_APP_URL_GLOBALS : AppUrlGlobals;
    private static function get_NULL_APP_URL_GLOBALS() : AppUrlGlobals { ensureJavaStaticFields(); return jvalue_NULL_APP_URL_GLOBALS; }
    public static var NULL_APP_URL_GLOBALS(get, never) : AppUrlGlobals
    #else
    public static final NULL_APP_URL_GLOBALS : AppUrlGlobals = new AppUrlGlobals()
    #end
    ;
    private var path : String;
    public override function isTestingMode() : Bool {
        return false;
    }

    public override function getWebappPath() : String {
        return this.path;
    }

    // synchronized
    public function setWebappPath(path : String) : Void {
        this.path = path;
        if (!(StringTools.endsWith(this.path, "\\") || StringTools.endsWith(this.path, "/"))) {
            this.path = this.path + "\\";
        }
    }

    public override function getTestHtmlPath() : String {
        return StringUtil.getInstance().EMPTY_STRING;
    }

    // throws Exception
    public override function getMainPath() : String {
        return this.path;
    }

    public function new() {
        super();
        this.path = StringUtil.getInstance().EMPTY_STRING;
    }
}

