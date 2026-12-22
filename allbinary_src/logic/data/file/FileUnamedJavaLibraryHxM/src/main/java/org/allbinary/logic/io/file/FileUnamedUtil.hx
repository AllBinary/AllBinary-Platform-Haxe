/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary.logic.io.file;

import org.allbinary.string.CommonSeps;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class FileUnamedUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new FileUnamedUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : FileUnamedUtil;
    private static function get_instance() : FileUnamedUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : FileUnamedUtil
    #else
    private static final instance : FileUnamedUtil = new FileUnamedUtil()
    #end
    ;
    public static function getInstance() : FileUnamedUtil {
        return FileUnamedUtil.instance;
    }

    private final commonSeps : CommonSeps = CommonSeps.getInstance();
    public function process(string : String) : String {
        var simplifiedString : String = string.toLowerCase();
        simplifiedString = StringTools.replace(simplifiedString, jre.lang.JavaString.text(this.commonSeps.SPACE), jre.lang.JavaString.text(this.commonSeps.UNDERSCORE));
        simplifiedString = StringTools.replace(simplifiedString, jre.lang.JavaString.text(this.commonSeps.DASH), jre.lang.JavaString.text(this.commonSeps.UNDERSCORE));
        return simplifiedString;
    }

    public function new() {
    }
}

