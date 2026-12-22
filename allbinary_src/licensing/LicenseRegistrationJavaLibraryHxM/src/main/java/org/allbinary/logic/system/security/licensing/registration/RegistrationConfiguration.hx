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
package org.allbinary.logic.system.security.licensing.registration;

import jre.io.DataInputStream;
import jre.io.InputStream;
import jre.io.OutputStream;
import org.allbinary.logic.io.AbDataOutputStream;
import org.allbinary.logic.io.FileStreamFactory;
import org.allbinary.logic.io.StreamUtil;
import org.allbinary.logic.io.file.FileFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.log.PreLogUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class RegistrationConfiguration {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new RegistrationConfiguration();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_SINGLETON : RegistrationConfiguration;
    private static function get_SINGLETON() : RegistrationConfiguration { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : RegistrationConfiguration
    #else
    private static final SINGLETON : RegistrationConfiguration = new RegistrationConfiguration()
    #end
    ;
    private var registrationCode : String = "No Registration Code";
    public final NAME : String = "registrationid";
    private final FILE : String = "Registration.dat";
    public function new() {
        try {
            if (FileFactory.getInstance().isFile(this.FILE)) {
                this.read();
            } else {
                this.write();
            }
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
    }

    public static function getInstance() : RegistrationConfiguration {
        return RegistrationConfiguration.SINGLETON;
    }

    // throws Exception
    private function read() : Void {
        var fileInputStreamFactory : FileStreamFactory = FileStreamFactory.getInstance();
        var fileInputStream : InputStream = fileInputStreamFactory.getFileInputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE);
        var dataInputStream : DataInputStream = new DataInputStream(fileInputStream);
        this.setRegistrationCode(dataInputStream.readUTF());
        PreLogUtil.put(Std.string(new StringMaker().append("Read Configuration: ").append(Std.string(this))), this, "read");
    }

    // throws Exception
    public function write() : Void {
        var dataOutputStream : AbDataOutputStream = null;
        var jfin_N66840 : Int = 0; var jfinExc_N66840 : Dynamic = null;
        do {
            try {
            {
            this.logUtil.putF(Std.string(new StringMaker().append("Write Configuration: ").append(Std.string(this))), this, "write");
            var fileInputStreamFactory : FileStreamFactory = FileStreamFactory.getInstance();
            var fileOutputStream : OutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE);
            dataOutputStream = new AbDataOutputStream(fileOutputStream);
            dataOutputStream.writeUTF(this.getRegistrationCode());
            dataOutputStream.flush();
        }
            } catch (jfinx_N66840 : Dynamic) { jfin_N66840 = 1; jfinExc_N66840 = jfinx_N66840; }
        } while (false);
        {
            StreamUtil.getInstance().close(dataOutputStream);
        }
        if (jfin_N66840 == 1) throw jfinExc_N66840;
    }

    public function toString() : String {
        return Std.string(new StringMaker().append("Registration Code: ").append(this.getRegistrationCode()));
    }

    public function setRegistrationCode(registrationCode : String) : Void {
        this.registrationCode = registrationCode;
    }

    public function getRegistrationCode() : String {
        return this.registrationCode;
    }

}

