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

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.java.anyType.clazz.ClassUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileItemStream;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class HttpFileUploadUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new HttpFileUploadUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : HttpFileUploadUtil;
    private static function get_instance() : HttpFileUploadUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : HttpFileUploadUtil
    #else
    private static final instance : HttpFileUploadUtil = new HttpFileUploadUtil()
    #end
    ;
    public static function getInstance() : HttpFileUploadUtil {
        return HttpFileUploadUtil.instance;
    }

    public function new() {
    }

    // throws Exception
    public function isValid(anyType : Any) : Bool {
        if (anyType != null && !(Std.isOfType(anyType, String))) {
            if (Std.isOfType(anyType, FileItem)) {
                return true;
            } else {
                throw new jre.lang.JavaException("Object Not Instance Of FileItem but is: " + ClassUtil.viewAll(anyType, CommonSeps.getInstance().NEW_LINE));
            }
        }
        return false;
    }

    public static function log(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], FileItemStream))) {
            HttpFileUploadUtil.log_FileItemStream(args[0]);
            return null;
        }
        if (args.length == 1) {
            HttpFileUploadUtil.log_FileItem(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: log");
    }

    // throws Exception
    public static function log_FileItemStream(fileItem : FileItemStream) : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        final stringBuffer : StringMaker = new StringMaker();
        final commonSeps : CommonSeps = CommonSeps.getInstance();
        stringBuffer.append("FileItem Log:");
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append("Content Type:");
        stringBuffer.append(fileItem.getContentType());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append("Field Name:");
        stringBuffer.append(fileItem.getFieldName());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append("Name:");
        stringBuffer.append(fileItem.getName());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append("Size:");
        stringBuffer.append(" Not Calculated Yet");
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTP)) {
            logUtil.putF(Std.string(stringBuffer), getInstance(), "log()");
        }
    }

    public static function log_FileItem(fileItem : FileItem) : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        final stringBuffer : StringMaker = new StringMaker();
        final commonSeps : CommonSeps = CommonSeps.getInstance();
        stringBuffer.append("FileItem Log:");
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append("Content Type:");
        stringBuffer.append(fileItem.getContentType());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append("Field Name:");
        stringBuffer.append(fileItem.getFieldName());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append("Name:");
        stringBuffer.append(fileItem.getName());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append("Size:");
        stringBuffer.appendlong(jre.lang.JavaNumber.toInt64(fileItem.getSize()));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)) {
            logUtil.putF(Std.string(stringBuffer), getInstance(), "log()");
        }
    }

}

