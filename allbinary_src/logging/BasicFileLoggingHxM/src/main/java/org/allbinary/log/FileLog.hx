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
package org.allbinary.log;

import jre.io.BufferedReader;
import jre.io.BufferedWriter;
import jre.io.File;
import jre.io.FileReader;
import jre.io.FileWriter;
//import java.io.RandomAccessFile;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogFormatUtil;
import org.allbinary.logic.string.StringMaker;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class FileLog {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_stringUtil = StringUtil.getInstance();
            jvalue_logFile = new File(FileLog.logPath, FileLog.fileName);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_stringUtil : StringUtil;
    private static function get_stringUtil() : StringUtil { ensureJavaStaticFields(); return jvalue_stringUtil; }
    private static var stringUtil(get, never) : StringUtil
    #else
    private static final stringUtil : StringUtil = StringUtil.getInstance()
    #end
    ;
    private static final logLength : haxe.Int64 = 33000000;
    private static final logPath : String = "g:\\log\\";
    private static final extension : String = "dat";
    private static final fileName : String = "log." + jre.lang.JavaField.text(FileLog.extension);
    private static final backupFileName : String = FileLog.fileName.concat(".bak");
    private static final ORG_ALLBINARY : String = "org.allbinary: ";
    private static var firstTime : Bool = true;
    #if cpp
    private static var jvalue_logFile : File;
    private static function get_logFile() : File { ensureJavaStaticFields(); return jvalue_logFile; }
    private static function set_logFile(v : File) : File { ensureJavaStaticFields(); return jvalue_logFile = v; }
    private static var logFile(get, set) : File
    #else
    private static var logFile : File = new File(FileLog.logPath, FileLog.fileName)
    #end
    ;
    private static var logFileBak : File = null;
    private static var fileOut : BufferedWriter = null;
    private static var backupIndex : Int = 0;
    public function new() {
    }

    // synchronized
    public static function createLogFile() : Bool {
        try {
            FileLog.logFile = new File(logPath, fileName);
            if (!FileLog.firstTime) {
                FileLog.fileOut = new BufferedWriter(new FileWriter(logFile));
            } else {
                FileLog.firstTime = false;
                var raFile : RandomAccessFile = new RandomAccessFile(logFile, "rw");
                raFile.seek(raFile.length());
                FileLog.fileOut = new BufferedWriter(new FileWriter(raFile.getFD()));
            }
            var canWrite : Bool = FileLog.logFile.canWrite();
            return canWrite;
        } catch (e : haxe.Exception) {
            trace("Error Creating Log: " + e);
            return false;
        }
    }

    // synchronized
    private static function createLogFileBackup() : Bool {
        try {
            final stringMaker : StringMaker = new StringMaker();
            FileLog.logFileBak = new File(logPath, Std.string(stringMaker.append(backupFileName).append(CommonSeps.getInstance().PERIOD).appendint(backupIndex)));
            while (FileLog.logFileBak.isFile()) {
                jre.lang.JavaField.op(FileLog.backupIndex++);
                stringMaker.delete(0, stringMaker.length());
                FileLog.logFileBak = new File(logPath, Std.string(stringMaker.append(backupFileName).append(CommonSeps.getInstance().PERIOD).appendint(backupIndex)));
            }
            var line : String = "";
            var tmpOut : BufferedWriter = new BufferedWriter(new FileWriter(logFileBak));
            var tmpIn : BufferedReader = new BufferedReader(new FileReader(logFile));
            while (tmpIn.ready()) {
                line = tmpIn.readLine();
                tmpOut.write(line, 0, line.length);
                tmpOut.newLine();
            }
            tmpOut.flush();
            tmpOut.close();
            tmpIn.close();
            FileLog.logFile.delete();
            return true;
        } catch (e : haxe.Exception) {
            trace("Error Creating Backup: " + e);
            return false;
        }
    }

    public static function put(...args : Dynamic) : Dynamic {
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], String)) && (args[2] == null || Std.isOfType(args[2], String)) && !((args[0] == null || Std.isOfType(args[0], String)) && (args[1] == null || Std.isOfType(args[1], String)) && (args[2] == null || Std.isOfType(args[2], String)))) {
            return FileLog.put_String_Any_String(args[0], args[1], args[2]);
        }
        if (args.length == 4 && (args[0] == null || Std.isOfType(args[0], String)) && (args[2] == null || Std.isOfType(args[2], String)) && (args[3] == null || Std.isOfType(args[3], haxe.Exception))) {
            return FileLog.put_String_Any_String_Throwable(args[0], args[1], args[2], args[3]);
        }
        if (args.length == 3) {
            return FileLog.put_String_String_String(args[0], args[1], args[2]);
        }
        if (args.length == 4) {
            return FileLog.put_String_String_String_Exception(args[0], args[1], args[2], args[3]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: put");
    }

    // synchronized
    public static function put_String_Any_String(specialMessage : String, anyType : Any, functionName : String) : String {
        return FileLog.put(specialMessage, anyType, functionName, null);
    }

    // synchronized
    public static function put_String_Any_String_Throwable(specialMessage : String, anyType : Any, functionName : String, exception : haxe.Exception) : String {
        try {
            if (FileLog.firstTime == true) {
                FileLog.createLogFileBackup();
                if (createLogFile() == false) {
                    return "Log File Creation Error";
                }
            }
            var length : haxe.Int64 = haxe.Int64.ofInt(jre.lang.JavaString.length(FileLog.logFile));
            if (length > FileLog.logLength) {
                if (!(createLogFileBackup()) || createLogFile() == false) {
                    return "Couldn't Create a Backup file";
                }
            }
            var className : String = stringUtil.NULL_STRING;
            if (functionName == null) {
                functionName = FileLog.stringUtil.NULL_STRING;
            }
            if (specialMessage == null) {
                specialMessage = FileLog.stringUtil.NULL_STRING;
            }
            if (std.Type.getClassName(std.Type.getClass(anyType)) != null) {
                className = jre.lang.JavaString.fromAny(std.Type.getClassName(std.Type.getClass(anyType)));
            }
            final message : String = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception);
            FileLog.fileOut.write(message, 0, message.length);
            FileLog.fileOut.newLine();
            FileLog.fileOut.flush();
            return jre.lang.JavaField.text(FileLog.ORG_ALLBINARY) + message;
        } catch (e : haxe.Exception) {
            return "Error: " + e;
        }
    }

    // synchronized
    public static function put_String_String_String(specialMessage : String, className : String, functionName : String) : String {
        return FileLog.put(specialMessage, className, functionName, null);
    }

    // synchronized
    public static function put_String_String_String_Exception(specialMessage : String, className : String, functionName : String, exception : haxe.Exception) : String {
        try {
            if (FileLog.firstTime == true) {
                FileLog.createLogFileBackup();
                if (createLogFile() == false) {
                    return "Log File Creation Error";
                }
            }
            var length : haxe.Int64 = haxe.Int64.ofInt(jre.lang.JavaString.length(FileLog.logFile));
            if (length > FileLog.logLength) {
                if (!(createLogFileBackup()) || createLogFile() == false) {
                    return "Couldn't Create a Backup file";
                }
            }
            if (functionName == null) {
                functionName = FileLog.stringUtil.NULL_STRING;
            }
            if (specialMessage == null) {
                specialMessage = FileLog.stringUtil.NULL_STRING;
            }
            final message : String = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception);
            FileLog.fileOut.write(message, 0, message.length);
            FileLog.fileOut.newLine();
            FileLog.fileOut.flush();
            return jre.lang.JavaField.text(FileLog.ORG_ALLBINARY) + message;
        } catch (e : haxe.Exception) {
            return "Error: " + e;
        }
    }

    public static function getFilePath() : String {
        return FileLog.logPath + FileLog.fileName;
    }

}

