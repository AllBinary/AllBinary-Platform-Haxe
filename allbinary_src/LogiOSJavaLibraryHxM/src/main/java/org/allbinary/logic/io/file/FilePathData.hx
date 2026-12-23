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
package org.allbinary.logic.io.file;

import jre.io.File;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class FilePathData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new FilePathData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : FilePathData;
    private static function get_instance() : FilePathData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : FilePathData
    #else
    private static final instance : FilePathData = new FilePathData()
    #end
    ;
    public static function getInstance() : FilePathData {
        return FilePathData.instance;
    }

    @:jchar public final SEPARATORCHAR : Int = File.separatorChar;
    public var PATH_START : String = File.separator;
    public function new() {
        if (File.separatorChar == "\\".code) {
            this.PATH_START = File.separator + File.separator;
        }
    }

}

