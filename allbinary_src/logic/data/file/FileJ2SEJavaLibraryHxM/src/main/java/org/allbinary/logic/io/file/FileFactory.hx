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


#if cpp
@:cppFileCode('#include <mutex>')
#end
class FileFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new FileFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : FileFactory;
    private static function get_instance() : FileFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : FileFactory
    #else
    private static final instance : FileFactory = new FileFactory()
    #end
    ;
    public static function getInstance() : FileFactory {
        return FileFactory.instance;
    }

    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.getInstanceFor_String(args[0]);
        }
        if (args.length == 2) {
            return this.getInstanceFor_AbFile_String(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception
    public function getInstanceFor_String(filePath : String) : AbFile {
        return AbFile.createAbFileFromRawPath(filePath);
    }

    // throws Exception
    public function getInstanceFor_AbFile_String(file : AbFile, childFilePath : String) : AbFile {
        return AbFile.createAbFileWithChild(file, childFilePath);
    }

    // throws Exception
    public function isFile(path : String) : Bool {
        var file : AbFile = AbFile.createAbFile(path);
        if (file.exists()) {
            return true;
        } else {
            return false;
        }
    }

    public function new() {
    }
}

