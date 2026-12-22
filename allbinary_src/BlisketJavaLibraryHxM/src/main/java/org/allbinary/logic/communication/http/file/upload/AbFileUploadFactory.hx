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

import jre.util.ArrayList;
import jre.util.List;
//import javax.servlet.http.HttpServletRequest;
import org.allbinary.logic.communication.http.AbFileItemFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.apache.commons.fileupload.FileItemIterator;
import org.apache.commons.fileupload.FileItemStream;
import org.apache.commons.fileupload.FileItemUtil;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AbFileUploadFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AbFileUploadFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : AbFileUploadFactory;
    private static function get_instance() : AbFileUploadFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AbFileUploadFactory
    #else
    private static final instance : AbFileUploadFactory = new AbFileUploadFactory()
    #end
    ;
    public static function getInstance() : AbFileUploadFactory {
        return AbFileUploadFactory.instance;
    }

    public function new() {
    }

    // throws Exception
    public function getFileItemStreamList(httpServletRequest : HttpServletRequest) : List<Dynamic> {
        try {
            var fileUpload : AbFileUpload = new AbFileUpload(new AbFileItemFactory());
            var iterator : FileItemIterator = fileUpload.getItemIterator(httpServletRequest);
            var items : List<Dynamic> = new ArrayList();
            while (iterator.hasNext()) {
                var fileItemStream : FileItemStream = iterator.next();
                HttpFileUploadUtil.log(fileItemStream);
                var fileItem : AbFileItem = new AbFileItem(fileItemStream.getName(), fileItemStream.getFieldName(), jre.lang.JavaString.bytesOf(FileItemUtil.getInstance(), fileItemStream));
                items.add(fileItem);
            }
            return items;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPERROR)) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, "get()", e);
            }
            throw e;
        }
    }

    // throws Exception
    public function getFileItemList(httpServletRequest : HttpServletRequest) : List<Dynamic> {
        try {
            var abFileUpload : AbFileUpload = new AbFileUpload(new AbFileItemFactory());
            return abFileUpload.parseRequest(httpServletRequest);
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, "get()", e);
            }
            throw e;
        }
    }

}

