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
package org.allbinary.logic.io.file;

//import java.nio.channels.FileChannel;
//import java.nio.channels.FileLock;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.AbFileOutputStream;
import org.allbinary.logic.io.StreamUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class FileLockUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new FileLockUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : FileLockUtil;
    private static function get_instance() : FileLockUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : FileLockUtil
    #else
    private static final instance : FileLockUtil = new FileLockUtil()
    #end
    ;
    public static function getInstance() : FileLockUtil {
        return FileLockUtil.instance;
    }

    public function new() {
    }

    // throws Exception
    public function getAll(vector : BasicArrayList, isReturnOnFailure : Bool) : BasicArrayList {
        var fileLockVector : BasicArrayList = new BasicArrayListD();
        final size : Int = vector.size();
        for (index in 0...size) {
            var file : AbFile = (cast vector.get(index) : AbFile);
            var fileLock : FileLock = this.getLock(file);
            if (fileLock != null) {
                this.logUtil.putF("File Lock Obtained: " + file.getAbsolutePath(), this, "getAll");
                fileLockVector.add(fileLock);
            } else if (isReturnOnFailure) {
                this.logUtil.putF("Total Locks Obtained: " + fileLockVector.size(), this, "getAll");
                return fileLockVector;
            }
        }
        this.logUtil.putF("Total Locks Obtained: " + fileLockVector.size(), this, "getAll");
        return fileLockVector;
    }

    // throws Exception
    public function getAllPossible(vector : BasicArrayList) : BasicArrayList {
        return this.getAll(vector, false);
    }

    // throws Exception
    public function getAllOrNone(vector : BasicArrayList) : BasicArrayList {
        var fileLockVector : BasicArrayList = this.getAll(vector, true);
        if (vector.size() != fileLockVector.size()) {
            return new BasicArrayListD();
        } else {
            return fileLockVector;
        }
    }

    public function getLock(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], AbFile))) {
            return this.getLock_AbFile(args[0]);
        }
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], AbFileOutputStream))) {
            return this.getLock_AbFileOutputStream(args[0]);
        }
        if (args.length == 1) {
            return this.getLock_FileChannel(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getLock");
    }

    // throws Exception
    public function getLock_AbFile(file : AbFile) : FileLock {
        var jfin_N66899 : Int = 0; var jfinExc_N66899 : Dynamic = null; var jfinRet_N66899 : Null<FileLock> = null;
        do {
            try {
            try {
            { jfinRet_N66899 = this.getLock(AbFileOutputStream.createFromAbFileAppend(file, true)); jfin_N66899 = 2; break; }
        } catch (e : haxe.Exception) {
            this.logUtil.put("Exception returns null", this, "getLock", e);
            { jfinRet_N66899 = null; jfin_N66899 = 2; break; }
        }
            } catch (jfinx_N66899 : Dynamic) { jfin_N66899 = 1; jfinExc_N66899 = jfinx_N66899; }
        } while (false);
        {
        }
        if (jfin_N66899 == 1) throw jfinExc_N66899;
        return jfinRet_N66899;
    }

    // throws Exception
    public function getLock_AbFileOutputStream(fileOutputStream : AbFileOutputStream) : FileLock {
        var jfin_N67106 : Int = 0; var jfinExc_N67106 : Dynamic = null; var jfinRet_N67106 : Null<FileLock> = null;
        do {
            try {
            try {
            var fileLock : FileLock = this.getLock(fileOutputStream.getChannel());
            { jfinRet_N67106 = fileLock; jfin_N67106 = 2; break; }
        } catch (e : haxe.Exception) {
            this.logUtil.put("Exception returns null", this, "getLock", e);
            { jfinRet_N67106 = null; jfin_N67106 = 2; break; }
        }
            } catch (jfinx_N67106 : Dynamic) { jfin_N67106 = 1; jfinExc_N67106 = jfinx_N67106; }
        } while (false);
        {
            this.logUtil.putF("Finally - Closing FileOutputStream", this, "getLock");
            StreamUtil.getInstance().close(fileOutputStream);
        }
        if (jfin_N67106 == 1) throw jfinExc_N67106;
        return jfinRet_N67106;
    }

    // throws Exception
    public function getLock_FileChannel(fileChannel : FileChannel) : FileLock {
        var jfin_N67413 : Int = 0; var jfinExc_N67413 : Dynamic = null; var jfinRet_N67413 : Null<FileLock> = null;
        do {
            try {
            try {
            var fileLock : FileLock = fileChannel.tryLock();
            { jfinRet_N67413 = fileLock; jfin_N67413 = 2; break; }
        } catch (e : haxe.Exception) {
            this.logUtil.put("Exception returns null", this, "getLock", e);
            { jfinRet_N67413 = null; jfin_N67413 = 2; break; }
        }
            } catch (jfinx_N67413 : Dynamic) { jfin_N67413 = 1; jfinExc_N67413 = jfinx_N67413; }
        } while (false);
        {
            this.logUtil.putF("Finally - Closing FileChannel", this, "getLock");
            fileChannel.close();
        }
        if (jfin_N67413 == 1) throw jfinExc_N67413;
        return jfinRet_N67413;
    }

}

