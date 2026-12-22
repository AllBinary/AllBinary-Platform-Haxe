// Generated Code Do Not Modify
package org.apache.commons.fileupload;

import jre.io.ByteArrayOutputStream;
import jre.io.InputStream;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.StreamUtil;
import org.allbinary.logic.io.file.AbFile;
import org.allbinary.logic.io.file.AbFileNativeUtil;
import org.allbinary.logic.string.StringMaker;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class FileItemUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new FileItemUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : FileItemUtil;
    private static function get_instance() : FileItemUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : FileItemUtil
    #else
    private static final instance : FileItemUtil = new FileItemUtil()
    #end
    ;
    public static function getInstance() : FileItemUtil {
        return FileItemUtil.instance;
    }

    public final DEFAULT_CHARSET : String = "ISO-8859-1";
    public function getString(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || jre.lang.JavaObject.isArray(args[0]))) {
            return this.getString_byteArray(args[0]);
        }
        if (args.length == 1) {
            return this.getString_FileItemStream(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getString");
    }

    // throws Exception
    public function getString_byteArray(byteArray : haxe.ds.Vector<Int>) : String {
        return jre.lang.JavaString.fromBytes(byteArray, this.DEFAULT_CHARSET);
    }

    // throws Exception
    public function getString_FileItemStream(fileItem : FileItemStream) : String {
        return new String(this.getBytes(fileItem), DEFAULT_CHARSET);
    }

    // throws Exception
    public function getBytes(fileItem : FileItemStream) : haxe.ds.Vector<Int> {
        final streamUtil : StreamUtil = StreamUtil.getInstance();
        var inputStream : InputStream = null;
        var outputStream : ByteArrayOutputStream = null;
        var jfin_N66308 : Int = 0; var jfinExc_N66308 : Dynamic = null; var jfinRet_N66308 : Null<haxe.ds.Vector<Int>> = null;
        do {
            try {
            {
            inputStream = fileItem.openStream();
            outputStream = new ByteArrayOutputStream();
            if (fileItem.isFormField()) {
                this.logUtil.putF("FileItemStream FieldName: " + fileItem.getFieldName(), this, "write()");
            } else {
                var stringBuffer : StringMaker = new StringMaker();
                stringBuffer.append("Uploaded File FieldName: ");
                stringBuffer.append(fileItem.getFieldName());
                stringBuffer.append(" name = ");
                stringBuffer.append(fileItem.getName());
                this.logUtil.putF(Std.string(stringBuffer), this, "write()");
            }
            outputStream = (cast streamUtil.get(inputStream, outputStream, haxe.ds.Vector.fromArrayCopy([for (index in 0...16384) 0])) : ByteArrayOutputStream);
            { jfinRet_N66308 = outputStream.toByteArray(); jfin_N66308 = 2; break; }
        }
            } catch (jfinx_N66308 : Dynamic) { jfin_N66308 = 1; jfinExc_N66308 = jfinx_N66308; }
        } while (false);
        {
            streamUtil.close(outputStream);
            streamUtil.close(inputStream);
        }
        if (jfin_N66308 == 1) throw jfinExc_N66308;
        return jfinRet_N66308;
    }

    // throws Exception
    public function write(fileItem : FileItem, file : AbFile) : Void {
        fileItem.write(AbFileNativeUtil.get(file));
    }

    public function new() {
    }
}

