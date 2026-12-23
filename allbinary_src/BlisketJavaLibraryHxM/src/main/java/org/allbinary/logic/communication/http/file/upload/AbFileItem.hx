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

import jre.io.File;
import jre.io.IOException;
import jre.io.InputStream;
import jre.io.OutputStream;
import jre.io.UnsupportedEncodingException;
import org.allbinary.logic.communication.log.ForcedLogUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.AbFile;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.string.CommonStrings;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileItemHeaders;
import org.apache.commons.fileupload.FileItemUtil;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class AbFileItem implements FileItem {
    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final name : String;
    private var fieldName : String;
    private final byteArray : haxe.ds.Vector<Int>;
    public function new(name : String, fieldName : String, byteArray : haxe.ds.Vector<Int>) {
        this.name = name;
        this.fieldName = fieldName;
        this.byteArray = byteArray;
    }

    // throws IOException
    public function getInputStream() : InputStream {
        throw new IOException(this.commonStrings.NOT_IMPLEMENTED);
    }

    public function getContentType() : String {
        return null;
    }

    public function getName() : String {
        return this.name;
    }

    public function isInMemory() : Bool {
        return true;
    }

    public function getSize() : haxe.Int64 {
        return haxe.Int64.ofInt(this.byteArray.length);
    }

    public function get() : haxe.ds.Vector<Int> {
        return this.byteArray;
    }

    public function getString(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.getString_String(args[0]);
        }
        if (args.length == 0) {
            return this.getString_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getString");
    }

    // throws UnsupportedEncodingException
    public function getString_String(encoding : String) : String {
        return jre.lang.JavaString.fromBytes(this.byteArray, encoding);
    }

    public function getString_() : String {
        try {
            return FileItemUtil.getInstance().getString(this.byteArray);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getString", e);
            }
            return StringUtil.getInstance().EMPTY_STRING;
        }
    }

    public function write(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], File))) {
            this.write_File(args[0]);
            return null;
        }
        if (args.length == 1) {
            this.write_AbFile(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: write");
    }

    // throws Exception
    public function write_File(file : File) : Void {
        throw new jre.lang.JavaException(this.commonStrings.NOT_IMPLEMENTED);
    }

    // throws Exception
    public function write_AbFile(file : AbFile) : Void {
        throw new jre.lang.JavaException(this.commonStrings.NOT_IMPLEMENTED);
    }

    public function delete() : Void {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, "delete()");
    }

    public function getFieldName() : String {
        return this.fieldName;
    }

    public function setFieldName(name : String) : Void {
        this.fieldName = name;
    }

    public function isFormField() : Bool {
        if (StringValidationUtil.getInstance().isEmpty(this.fieldName)) {
            return false;
        } else {
            return true;
        }
    }

    public function setFormField(state : Bool) : Void {
    }

    // throws IOException
    public function getOutputStream() : OutputStream {
        throw new IOException(this.commonStrings.NOT_IMPLEMENTED);
    }

    public function getHeaders() : FileItemHeaders {
        throw new jre.lang.JavaException(this.commonStrings.NOT_IMPLEMENTED);
    }

    public function setHeaders(fih : FileItemHeaders) : Void {
        throw new jre.lang.JavaException(this.commonStrings.NOT_IMPLEMENTED);
    }

}

