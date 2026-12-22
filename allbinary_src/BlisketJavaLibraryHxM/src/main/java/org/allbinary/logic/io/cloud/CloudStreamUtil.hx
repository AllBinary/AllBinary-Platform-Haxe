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

import jre.io.InputStream;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.AbFile;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class CloudStreamUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new CloudStreamUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : CloudStreamUtil;
    private static function get_instance() : CloudStreamUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : CloudStreamUtil
    #else
    private static final instance : CloudStreamUtil = new CloudStreamUtil()
    #end
    ;
    public static function getInstance() : CloudStreamUtil {
        return CloudStreamUtil.instance;
    }

    // throws Exception
    public function getFile(file : AbFile) : InputStream {
        var inputStream : InputStream = AbFileInputStream.createFromAbFile(file);
        var available : Int = inputStream.available();
        if (available > 0) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("Cloud File Bytes: " + available, this, "processRequest()");
            }
        }
        return inputStream;
    }

    // throws Exception
    public function getFileAnyWhere(file : AbFile) : InputStream {
        var inputStream : InputStream = new AbFileLocalInputStream(file);
        var available : Int = inputStream.available();
        if (available > 0) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("Local File Bytes: " + available, this, "processRequest()");
            }
        } else {
            inputStream = AbFileInputStream.createFromAbFile(file);
            available = inputStream.available();
            if (available > 0) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                    this.logUtil.putF("Cloud File Bytes: " + available, this, "processRequest()");
                }
            }
        }
        return inputStream;
    }

    // throws Exception
    public function getFileLocal(file : AbFile) : InputStream {
        var inputStream : InputStream = new AbFileLocalInputStream(file);
        var available : Int = inputStream.available();
        if (available > 0) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("Local File Bytes: " + available, this, "processRequest()");
            }
        }
        return inputStream;
    }

    public function new() {
    }
}

