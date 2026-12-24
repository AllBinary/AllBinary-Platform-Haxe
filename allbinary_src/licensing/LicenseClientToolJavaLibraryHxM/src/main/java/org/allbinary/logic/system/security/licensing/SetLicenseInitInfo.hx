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
package org.allbinary.logic.system.security.licensing;

import jre.io.BufferedReader;
import jre.io.InputStreamReader;
import org.allbinary.business.init.LicenseInitInfo;
import org.allbinary.business.init.LicenseInitInfoUtil;
import org.allbinary.logic.io.file.FileFactory;
import org.allbinary.globals.PATH_GLOBALS;
import jre.io.File;
import jre.io.FileReader;
import jre.io.LineNumberReader;
import org.allbinary.util.BasicArrayList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class SetLicenseInitInfo {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_stdinput = new BufferedReader(new InputStreamReader(System.in_));
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_stdinput : BufferedReader;
    private static function get_stdinput() : BufferedReader { ensureJavaStaticFields(); return jvalue_stdinput; }
    private static function set_stdinput(v : BufferedReader) : BufferedReader { ensureJavaStaticFields(); return jvalue_stdinput = v; }
    private static var stdinput(get, set) : BufferedReader
    #else
    private static var stdinput : BufferedReader = new BufferedReader(new InputStreamReader(System.in_))
    #end
    ;
    private var vector : BasicArrayList = new BasicArrayListD();
    public function new(options : haxe.ds.Vector<String>) {
        LicenseInitInfoUtil.getInstance().setFilePath(PrintLicenseInitInfo.PATH + PATH_GLOBALS.getInstance().INIT_PATH);
        for (index in 1...options.length) {
            this.vector.add(options[index]);
        }
    }

    // throws Exception
    public function getLicenseInitInfo() : LicenseInitInfo {
        var licenseInitInfoUtil : LicenseInitInfoUtil = LicenseInitInfoUtil.getInstance();
        if (FileFactory.getInstance().isFile(licenseInitInfoUtil.INITFILENAME)) {
            return licenseInitInfoUtil.read();
        } else {
            return new LicenseInitInfo();
        }
    }

    public function createNewLicenseInitInfo(licenceServerVector : BasicArrayList) : Void {
        try {
            if (licenceServerVector == null) {
                throw new jre.lang.JavaException("null BasicArrayList Passed - Just Make Empty if you want");
            }
            var licenseInitInfo : LicenseInitInfo = this.getLicenseInitInfo();
            trace("License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php");
            licenseInitInfo.clearServers();
            var file : File = new File(jre.lang.JavaField.text(PrintLicenseInitInfo.PATH) + "licenseservers.txt");
            var reader : FileReader = new FileReader(file);
            var lineNumberReader : LineNumberReader = new LineNumberReader(reader);
            while (lineNumberReader.ready()) {
                licenseInitInfo.addServer(lineNumberReader.readLine());
            }
            LicenseInitInfoUtil.getInstance().write(licenseInitInfo);
            LicenseInitInfoUtil.getInstance().read();
        } catch (e : haxe.Exception) {
            trace("Error: " + e);
            trace(e.details());
        }
    }

    // throws Exception
    public static function main(args : haxe.ds.Vector<String>) : Void {
        var initInfo : SetLicenseInitInfo = new SetLicenseInitInfo(args);
        initInfo.createNewLicenseInitInfo(new BasicArrayListD());
    }

}

