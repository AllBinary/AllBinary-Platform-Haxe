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

import org.allbinary.logic.io.path.AbPathData;
import org.allbinary.logic.string.StringMaker;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class FREEBLISKET_PATH_GLOBALS {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new FREEBLISKET_PATH_GLOBALS();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : FREEBLISKET_PATH_GLOBALS;
    private static function get_instance() : FREEBLISKET_PATH_GLOBALS { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : FREEBLISKET_PATH_GLOBALS
    #else
    private static final instance : FREEBLISKET_PATH_GLOBALS = new FREEBLISKET_PATH_GLOBALS()
    #end
    ;
    public static function getInstance() : FREEBLISKET_PATH_GLOBALS {
        return FREEBLISKET_PATH_GLOBALS.instance;
    }

    public final INSTALLPATH : String;
    public final XSLPATH : String;
    public final TEMPLATEPATH : String = "template" + jre.lang.JavaField.text(AbPathData.getInstance().SEPARATOR);
    public final STYLEPATH : String;
    public final THEMEPATH : String;
    public final DBINITPATH : String = jre.lang.JavaField.text(PATH_GLOBALS.getInstance().INIT_PATH) + "db" + jre.lang.JavaField.text(AbPathData.getInstance().SEPARATOR);
    public final LINEDATAPATH : String = jre.lang.JavaField.text(PATH_GLOBALS.getInstance().INIT_PATH) + "lineData" + jre.lang.JavaField.text(AbPathData.getInstance().SEPARATOR);
    public final CONFIGURATIONPATH : String;
    public final USERCONFIGURATIONPATH : String;
    public final CONTEXTCONFIGURATIONPATH : String;
    public final LICENSEERRORPAGE : String = "LicensingError.jsp";
    public final ERRORPAGE : String = "Error.jsp";
    public function new() {
        this.STYLEPATH = this.TEMPLATEPATH + "style" + jre.lang.JavaField.text(AbPathData.getInstance().SEPARATOR);
        this.THEMEPATH = this.STYLEPATH + "theme" + jre.lang.JavaField.text(AbPathData.getInstance().SEPARATOR);
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append("install");
        stringBuffer.append(AbPathData.getInstance().SEPARATOR);
        this.INSTALLPATH = Std.string(stringBuffer);
        stringBuffer.delete(0, stringBuffer.length());
        stringBuffer.append(PATH_GLOBALS.getInstance().INIT_PATH);
        stringBuffer.append("views");
        stringBuffer.append(AbPathData.getInstance().SEPARATOR);
        this.XSLPATH = Std.string(stringBuffer);
        stringBuffer.delete(0, stringBuffer.length());
        stringBuffer.append(this.XSLPATH);
        stringBuffer.append("configuration");
        stringBuffer.append(AbPathData.getInstance().SEPARATOR);
        this.CONFIGURATIONPATH = Std.string(stringBuffer);
        stringBuffer.delete(0, stringBuffer.length());
        stringBuffer.append(this.CONFIGURATIONPATH);
        stringBuffer.append("user");
        stringBuffer.append(AbPathData.getInstance().SEPARATOR);
        this.USERCONFIGURATIONPATH = Std.string(stringBuffer);
        stringBuffer.delete(0, stringBuffer.length());
        stringBuffer.append(this.CONFIGURATIONPATH);
        stringBuffer.append("context");
        stringBuffer.append(AbPathData.getInstance().SEPARATOR);
        this.CONTEXTCONFIGURATIONPATH = Std.string(stringBuffer);
        stringBuffer.delete(0, stringBuffer.length());
    }

}

