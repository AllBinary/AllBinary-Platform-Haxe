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
package org.allbinary.logic.system.security;

import jre.io.ByteArrayOutputStream;
import jre.io.InputStream;
import org.allbinary.logic.io.StreamUtil;
import org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt;
import org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AbCryptUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AbCryptUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AbCryptUtil;
    private static function get_instance() : AbCryptUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AbCryptUtil
    #else
    private static final instance : AbCryptUtil = new AbCryptUtil()
    #end
    ;
    public static function getInstance() : AbCryptUtil {
        return AbCryptUtil.instance;
    }

    private final streamUtil : StreamUtil = StreamUtil.getInstance();
    public function new() {
    }

    // throws Exception
    public function decrypt(inputStream : InputStream, key : String) : haxe.ds.Vector<Int> {
        var outputStream : ByteArrayOutputStream = null;
        var jfin_N65958 : Int = 0; var jfinExc_N65958 : Dynamic = null; var jfinRet_N65958 : Null<haxe.ds.Vector<Int>> = null;
        do {
            try {
            {
            outputStream = (cast this.streamUtil.get(inputStream, new ByteArrayOutputStream(), haxe.ds.Vector.fromArrayCopy([for (index in 0...16384) 0])) : ByteArrayOutputStream);
            final abCrypt : AbCrypt = new AbCrypt(KeySpecFactory.getInstance().DESEDE);
            abCrypt.init(key);
            { jfinRet_N65958 = abCrypt.decrypt(outputStream.toByteArray()); jfin_N65958 = 2; break; }
        }
            } catch (jfinx_N65958 : Dynamic) { jfin_N65958 = 1; jfinExc_N65958 = jfinx_N65958; }
        } while (false);
        {
            this.streamUtil.close(outputStream);
            this.streamUtil.close(inputStream);
        }
        if (jfin_N65958 == 1) throw jfinExc_N65958;
        return jfinRet_N65958;
    }

}

