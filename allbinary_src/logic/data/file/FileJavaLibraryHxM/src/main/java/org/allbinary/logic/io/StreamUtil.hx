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

import jre.io.ByteArrayOutputStream;
import jre.io.Closeable;
import jre.io.InputStream;
import jre.io.OutputStream;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class StreamUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new StreamUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : StreamUtil;
    private static function get_instance() : StreamUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : StreamUtil
    #else
    private static final instance : StreamUtil = new StreamUtil()
    #end
    ;
    public static function getInstance() : StreamUtil {
        return StreamUtil.instance;
    }

    public function new() {
    }

    // throws Exception
    public function get(inputStream : InputStream, outputStream : OutputStream, buffer : haxe.ds.Vector<Int>) : OutputStream {
        var len : Int = 0;
        while (true) {
            len = inputStream.read(buffer, 0, buffer.length);
            if (len != -1) {
            } else {
                break;
            }
            outputStream.write(buffer, 0, len);
        }
        return outputStream;
    }

    // throws Exception
    public function getByteArray(inputStream : InputStream, outputStream2 : ByteArrayOutputStream, byteArray : haxe.ds.Vector<Int>) : haxe.ds.Vector<Int> {
        final outputStream : ByteArrayOutputStream = outputStream2;
        var jfin_N66271 : Int = 0; var jfinExc_N66271 : Dynamic = null; var jfinRet_N66271 : Null<haxe.ds.Vector<Int>> = null;
        do {
            try {
            try {
            this.get(inputStream, outputStream, byteArray);
            { jfinRet_N66271 = outputStream.toByteArray(); jfin_N66271 = 2; break; }
        } catch (e : haxe.Exception) {
            throw e;
        }
            } catch (jfinx_N66271 : Dynamic) { jfin_N66271 = 1; jfinExc_N66271 = jfinx_N66271; }
        } while (false);
        {
            this.close(outputStream);
        }
        if (jfin_N66271 == 1) throw jfinExc_N66271;
        return jfinRet_N66271;
    }

    public function close(closeable : Closeable) : Bool {
        try {
            if (closeable != null) {
                closeable.close();
            }
            return true;
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CLOSE, e);
            return false;
        }
    }

}

