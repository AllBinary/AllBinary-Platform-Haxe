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
package org.allbinary.logic.io;

import org.allbinary.logic.io.file.AbFile;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class DataOutputStreamFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new DataOutputStreamFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : DataOutputStreamFactory;
    private static function get_instance() : DataOutputStreamFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : DataOutputStreamFactory
    #else
    private static final instance : DataOutputStreamFactory = new DataOutputStreamFactory()
    #end
    ;
    public static function getInstance() : DataOutputStreamFactory {
        return DataOutputStreamFactory.instance;
    }

    // throws Exception
    public function getInstanceForAbFile(file : AbFile) : AbDataOutputStream {
        final idFileOutputStream : AbFileOutputStream = AbFileOutputStream.createFromAbFile(file);
        final idOutData : AbDataOutputStream = new AbDataOutputStream(idFileOutputStream);
        return idOutData;
    }

    // throws Exception
    public function getInstanceFor(filePath : String, fileName : String) : AbDataOutputStream {
        final fileStreamFactory : FileStreamFactory = FileStreamFactory.getInstance();
        final fileOutputStream : AbFileOutputStream = fileStreamFactory.getFileOutputStreamInstance(filePath, fileName);
        var idOutData : AbDataOutputStream = new AbDataOutputStream(fileOutputStream);
        return idOutData;
    }

    public function new() {
    }
}

