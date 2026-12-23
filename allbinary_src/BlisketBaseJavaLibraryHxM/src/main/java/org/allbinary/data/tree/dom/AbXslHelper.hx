/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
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
package org.allbinary.data.tree.dom;

import jre.io.ByteArrayOutputStream;
//import javax.xml.transform.stream.StreamResult;
//import javax.xml.transform.stream.StreamSource;
import org.allbinary.logic.io.file.AbFile;
import org.allbinary.logic.io.path.AbPath;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AbXslHelper {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AbXslHelper();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AbXslHelper;
    private static function get_instance() : AbXslHelper { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AbXslHelper
    #else
    private static final instance : AbXslHelper = new AbXslHelper()
    #end
    ;
    public static function getInstance() : AbXslHelper {
        return AbXslHelper.instance;
    }

    public function translate(...args : Dynamic) : Dynamic {
        if (args.length == 2 && (args[0] == null || Std.isOfType(args[0], AbFile)) && (args[1] == null || Std.isOfType(args[1], AbFile))) {
            return this.translate_AbFile_AbFile(args[0], args[1]);
        }
        if (args.length == 2 && (args[0] == null || Std.isOfType(args[0], AbPath)) && (args[1] == null || Std.isOfType(args[1], AbPath))) {
            return this.translate_AbPath_AbPath(args[0], args[1]);
        }
        if (args.length == 2) {
            return this.translate_String_String(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: translate");
    }

    // throws Exception
    public function translate_AbFile_AbFile(xslFile : AbFile, xmlFile : AbFile) : String {
        return this.translate(xslFile.getAbsolutePath(), xmlFile.getAbsolutePath());
    }

    // throws Exception
    public function translate_AbPath_AbPath(xslPath : AbPath, xmlPath : AbPath) : String {
        return this.translate(xslPath.getPath(), xmlPath.getPath());
    }

    // throws Exception
    public function translate_String_String(xsltFilePath : String, xmlFilePath : String) : String {
        try {
            final outputStream : ByteArrayOutputStream = new ByteArrayOutputStream();
            return Std.string(XslHelper.getInstance().translate(new StreamSource(xsltFilePath), new StreamSource(xmlFilePath), new StreamResult(outputStream)));
        } catch (e : haxe.Exception) {
            throw e;
        }
    }

    public function new() {
    }
}

