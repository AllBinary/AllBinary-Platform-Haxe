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

import jre.io.FileNotFoundException;
import android.content.Context;
import org.allbinary.data.resource.ResourceUtil;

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
            jvalue_SINGLETON = new FileFactory(ResourceUtil.getInstance().getContext());
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : FileFactory;
    private static function get_SINGLETON() : FileFactory { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : FileFactory
    #else
    private static final SINGLETON : FileFactory = new FileFactory(ResourceUtil.getInstance().getContext())
    #end
    ;
    private var context : Context;
    public function new(context : Context) {
        this.context = context;
    }

    public static function getInstance() : FileFactory {
        return FileFactory.SINGLETON;
    }

    // throws Exception
    public function isFile(path : String) : Bool {
        try {
            this.context.openFileInput(path);
            return true;
        } catch (e : FileNotFoundException) {
            return false;
        }
    }

    public function getContext() : Context {
        return this.context;
    }

    // throws Exception
    public function getFile(filePath : String) : AbFile {
        return AbFile.createAbFileFromRawPath(filePath);
    }

    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            return this.getInstanceFor_AbFile_String(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception
    public function getInstanceFor_AbFile_String(file : AbFile, childFilePath : String) : AbFile {
        return AbFile.createAbFileWithChild(file, childFilePath);
    }

}

