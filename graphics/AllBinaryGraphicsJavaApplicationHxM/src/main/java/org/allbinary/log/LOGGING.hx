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
package org.allbinary.log;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.StdUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class LOGGING {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_logging = new BasicArrayListD();
            jvalue_GRAPHICSPAINT = new LOGGING("Graphics Paint");
            jvalue_GRAPHICSCREATION = new LOGGING("Graphics Creation");
            jvalue_GRAPHICSDELETION = new LOGGING("Graphics Deletion");
            jvalue_LOADINGERROR = new LOGGING("Loading Error");
            jvalue_MENUEVENT = new LOGGING("Menu Action Event");
            jvalue_MOUSEEVENT = new LOGGING("Mouse Action Event");
            jvalue_KEYEVENT = new LOGGING("Keyboard Action Event");
            jvalue_ACTIONEVENT = new LOGGING("Action Event");
            jvalue_ADJUSTMENTEVENT = new LOGGING("Adjustment Action Event");
            jvalue_COMPONENTEVENT = new LOGGING("Component Action Event");
            jvalue_CONTAINEREVENT = new LOGGING("Container Action Event");
            jvalue_FOCUSEVENT = new LOGGING("Focus Action Event");
            jvalue_HIERARCHYEVENT = new LOGGING("Hierarchy Action Event");
            jvalue_INPUTEVENT = new LOGGING("Input Action Event");
            jvalue_INVOCATIONEVENT = new LOGGING("Invocation Action Event");
            jvalue_ITEMEVENT = new LOGGING("Item Action Event");
            jvalue_PAINTEVENT = new LOGGING("Paint Action Event");
            jvalue_TEXTEVENT = new LOGGING("Text Action Event");
            jvalue_WINDOWEVENT = new LOGGING("Window Action Event");
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    private var name : String;
    #if cpp
    private static var jvalue_logging : BasicArrayList;
    private static function get_logging() : BasicArrayList { ensureJavaStaticFields(); return jvalue_logging; }
    private static function set_logging(v : BasicArrayList) : BasicArrayList { ensureJavaStaticFields(); return jvalue_logging = v; }
    private static var logging(get, set) : BasicArrayList
    #else
    private static var logging : BasicArrayList = new BasicArrayListD()
    #end
    ;
    public function new(value : String) {
        this.name = value;
        LOGGING.logging.add(value);
    }

    public static function contains(logType : LOGGING) : Bool {
        return LOGGING.logging.contains(Std.string(logType));
    }

    public function toString() : String {
        return this.name;
    }

    #if cpp
    private static var jvalue_GRAPHICSPAINT : LOGGING;
    private static function get_GRAPHICSPAINT() : LOGGING { ensureJavaStaticFields(); return jvalue_GRAPHICSPAINT; }
    public static var GRAPHICSPAINT(get, never) : LOGGING
    #else
    public static final GRAPHICSPAINT : LOGGING = new LOGGING("Graphics Paint")
    #end
    ;
    #if cpp
    private static var jvalue_GRAPHICSCREATION : LOGGING;
    private static function get_GRAPHICSCREATION() : LOGGING { ensureJavaStaticFields(); return jvalue_GRAPHICSCREATION; }
    public static var GRAPHICSCREATION(get, never) : LOGGING
    #else
    public static final GRAPHICSCREATION : LOGGING = new LOGGING("Graphics Creation")
    #end
    ;
    #if cpp
    private static var jvalue_GRAPHICSDELETION : LOGGING;
    private static function get_GRAPHICSDELETION() : LOGGING { ensureJavaStaticFields(); return jvalue_GRAPHICSDELETION; }
    public static var GRAPHICSDELETION(get, never) : LOGGING
    #else
    public static final GRAPHICSDELETION : LOGGING = new LOGGING("Graphics Deletion")
    #end
    ;
    #if cpp
    private static var jvalue_LOADINGERROR : LOGGING;
    private static function get_LOADINGERROR() : LOGGING { ensureJavaStaticFields(); return jvalue_LOADINGERROR; }
    public static var LOADINGERROR(get, never) : LOGGING
    #else
    public static final LOADINGERROR : LOGGING = new LOGGING("Loading Error")
    #end
    ;
    #if cpp
    private static var jvalue_MENUEVENT : LOGGING;
    private static function get_MENUEVENT() : LOGGING { ensureJavaStaticFields(); return jvalue_MENUEVENT; }
    public static var MENUEVENT(get, never) : LOGGING
    #else
    public static final MENUEVENT : LOGGING = new LOGGING("Menu Action Event")
    #end
    ;
    #if cpp
    private static var jvalue_MOUSEEVENT : LOGGING;
    private static function get_MOUSEEVENT() : LOGGING { ensureJavaStaticFields(); return jvalue_MOUSEEVENT; }
    public static var MOUSEEVENT(get, never) : LOGGING
    #else
    public static final MOUSEEVENT : LOGGING = new LOGGING("Mouse Action Event")
    #end
    ;
    #if cpp
    private static var jvalue_KEYEVENT : LOGGING;
    private static function get_KEYEVENT() : LOGGING { ensureJavaStaticFields(); return jvalue_KEYEVENT; }
    public static var KEYEVENT(get, never) : LOGGING
    #else
    public static final KEYEVENT : LOGGING = new LOGGING("Keyboard Action Event")
    #end
    ;
    #if cpp
    private static var jvalue_ACTIONEVENT : LOGGING;
    private static function get_ACTIONEVENT() : LOGGING { ensureJavaStaticFields(); return jvalue_ACTIONEVENT; }
    public static var ACTIONEVENT(get, never) : LOGGING
    #else
    public static final ACTIONEVENT : LOGGING = new LOGGING("Action Event")
    #end
    ;
    #if cpp
    private static var jvalue_ADJUSTMENTEVENT : LOGGING;
    private static function get_ADJUSTMENTEVENT() : LOGGING { ensureJavaStaticFields(); return jvalue_ADJUSTMENTEVENT; }
    public static var ADJUSTMENTEVENT(get, never) : LOGGING
    #else
    public static final ADJUSTMENTEVENT : LOGGING = new LOGGING("Adjustment Action Event")
    #end
    ;
    #if cpp
    private static var jvalue_COMPONENTEVENT : LOGGING;
    private static function get_COMPONENTEVENT() : LOGGING { ensureJavaStaticFields(); return jvalue_COMPONENTEVENT; }
    public static var COMPONENTEVENT(get, never) : LOGGING
    #else
    public static final COMPONENTEVENT : LOGGING = new LOGGING("Component Action Event")
    #end
    ;
    #if cpp
    private static var jvalue_CONTAINEREVENT : LOGGING;
    private static function get_CONTAINEREVENT() : LOGGING { ensureJavaStaticFields(); return jvalue_CONTAINEREVENT; }
    public static var CONTAINEREVENT(get, never) : LOGGING
    #else
    public static final CONTAINEREVENT : LOGGING = new LOGGING("Container Action Event")
    #end
    ;
    #if cpp
    private static var jvalue_FOCUSEVENT : LOGGING;
    private static function get_FOCUSEVENT() : LOGGING { ensureJavaStaticFields(); return jvalue_FOCUSEVENT; }
    public static var FOCUSEVENT(get, never) : LOGGING
    #else
    public static final FOCUSEVENT : LOGGING = new LOGGING("Focus Action Event")
    #end
    ;
    #if cpp
    private static var jvalue_HIERARCHYEVENT : LOGGING;
    private static function get_HIERARCHYEVENT() : LOGGING { ensureJavaStaticFields(); return jvalue_HIERARCHYEVENT; }
    public static var HIERARCHYEVENT(get, never) : LOGGING
    #else
    public static final HIERARCHYEVENT : LOGGING = new LOGGING("Hierarchy Action Event")
    #end
    ;
    #if cpp
    private static var jvalue_INPUTEVENT : LOGGING;
    private static function get_INPUTEVENT() : LOGGING { ensureJavaStaticFields(); return jvalue_INPUTEVENT; }
    public static var INPUTEVENT(get, never) : LOGGING
    #else
    public static final INPUTEVENT : LOGGING = new LOGGING("Input Action Event")
    #end
    ;
    #if cpp
    private static var jvalue_INVOCATIONEVENT : LOGGING;
    private static function get_INVOCATIONEVENT() : LOGGING { ensureJavaStaticFields(); return jvalue_INVOCATIONEVENT; }
    public static var INVOCATIONEVENT(get, never) : LOGGING
    #else
    public static final INVOCATIONEVENT : LOGGING = new LOGGING("Invocation Action Event")
    #end
    ;
    #if cpp
    private static var jvalue_ITEMEVENT : LOGGING;
    private static function get_ITEMEVENT() : LOGGING { ensureJavaStaticFields(); return jvalue_ITEMEVENT; }
    public static var ITEMEVENT(get, never) : LOGGING
    #else
    public static final ITEMEVENT : LOGGING = new LOGGING("Item Action Event")
    #end
    ;
    #if cpp
    private static var jvalue_PAINTEVENT : LOGGING;
    private static function get_PAINTEVENT() : LOGGING { ensureJavaStaticFields(); return jvalue_PAINTEVENT; }
    public static var PAINTEVENT(get, never) : LOGGING
    #else
    public static final PAINTEVENT : LOGGING = new LOGGING("Paint Action Event")
    #end
    ;
    #if cpp
    private static var jvalue_TEXTEVENT : LOGGING;
    private static function get_TEXTEVENT() : LOGGING { ensureJavaStaticFields(); return jvalue_TEXTEVENT; }
    public static var TEXTEVENT(get, never) : LOGGING
    #else
    public static final TEXTEVENT : LOGGING = new LOGGING("Text Action Event")
    #end
    ;
    #if cpp
    private static var jvalue_WINDOWEVENT : LOGGING;
    private static function get_WINDOWEVENT() : LOGGING { ensureJavaStaticFields(); return jvalue_WINDOWEVENT; }
    public static var WINDOWEVENT(get, never) : LOGGING
    #else
    public static final WINDOWEVENT : LOGGING = new LOGGING("Window Action Event")
    #end
    ;
}

