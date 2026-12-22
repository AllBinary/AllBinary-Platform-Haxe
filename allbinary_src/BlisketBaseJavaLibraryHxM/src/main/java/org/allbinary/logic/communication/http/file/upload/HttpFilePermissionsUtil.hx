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
package org.allbinary.logic.communication.http.file.upload;

import org.allbinary.logic.io.file.AbFile;
import org.allbinary.logic.io.path.AbPath;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class HttpFilePermissionsUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new HttpFilePermissionsUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : HttpFilePermissionsUtil;
    private static function get_instance() : HttpFilePermissionsUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : HttpFilePermissionsUtil
    #else
    private static final instance : HttpFilePermissionsUtil = new HttpFilePermissionsUtil()
    #end
    ;
    public static function getInstance() : HttpFilePermissionsUtil {
        return HttpFilePermissionsUtil.instance;
    }

    // throws Exception
    public function create(path : AbPath) : Void {
        var file : AbFile = AbFile.createAbFileFromAbPath(path);
        if (!file.isFile()) {
            file.createNewFile();
        }
    }

    public function new() {
    }
}

