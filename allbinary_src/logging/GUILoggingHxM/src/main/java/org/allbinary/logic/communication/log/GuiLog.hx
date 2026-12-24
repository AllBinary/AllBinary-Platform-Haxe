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
package org.allbinary.logic.communication.log;

//import java.awt.GridLayout;
//import javax.swing.JDialog;
import org.allbinary.string.CommonStrings;
//import javax.swing.JLabel;
//import javax.swing.JScrollPane;
//import javax.swing.JTextArea;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GuiLog {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GuiLog();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GuiLog;
    private static function get_instance() : GuiLog { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GuiLog
    #else
    private static final instance : GuiLog = new GuiLog()
    #end
    ;
    public static function getInstance() : GuiLog {
        return GuiLog.instance;
    }

    private final logFormatUtil : LogFormatUtil = LogFormatUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    public function new() {
    }

    // synchronized
    public function showDialog(msg : String) : Void {
        var error : JDialog = new JDialog();
        var size : Int = msg.length * 9;
        var x : Int = size;
        if (x > 550) {
            x = 550;
        }
        error.getContentPane().setLayout(new GridLayout(1, 1));
        if (size > 255) {
            var y : Int = 550;
            error.setSize(x, y);
            error.getContentPane().add(new JScrollPane(new JTextArea(msg)));
        } else if (size > 0) {
            var y : Int = 50;
            error.setSize(x, y);
            error.getContentPane().add(new JScrollPane(new JLabel(msg)));
        }
        error.show();
    }

    public function put(...args : Dynamic) : Dynamic {
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], String)) && (args[2] == null || Std.isOfType(args[2], String)) && !((args[0] == null || Std.isOfType(args[0], String)) && (args[1] == null || Std.isOfType(args[1], String)) && (args[2] == null || Std.isOfType(args[2], String)))) {
            return this.put_String_Any_String(args[0], args[1], args[2]);
        }
        if (args.length == 4 && (args[0] == null || Std.isOfType(args[0], String)) && (args[2] == null || Std.isOfType(args[2], String)) && (args[3] == null || Std.isOfType(args[3], haxe.Exception)) && !((args[0] == null || Std.isOfType(args[0], String)) && (args[1] == null || Std.isOfType(args[1], String)) && (args[2] == null || Std.isOfType(args[2], String)) && (args[3] == null || Std.isOfType(args[3], haxe.Exception)))) {
            return this.put_String_Any_String_Exception(args[0], args[1], args[2], args[3]);
        }
        if (args.length == 3) {
            return this.put_String_String_String(args[0], args[1], args[2]);
        }
        if (args.length == 4) {
            return this.put_String_String_String_Exception(args[0], args[1], args[2], args[3]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: put");
    }

    // synchronized
    public function put_String_Any_String(specialMessage : String, anyType : Any, functionName : String) : String {
        return this.put_String_Any_String_Exception(specialMessage, anyType, functionName, null);
    }

    // synchronized
    public function put_String_Any_String_Exception(specialMessage : String, anyType : Any, functionName : String, exception : haxe.Exception) : String {
        try {
            var data : String = this.logFormatUtil.get(specialMessage, std.Type.getClassName(std.Type.getClass(anyType)), functionName, exception);
            this.showDialog(data);
            trace(data);
            return data;
        } catch (e : haxe.Exception) {
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, "put", e);
            return "Logging Error";
        }
    }

    // synchronized
    public function put_String_String_String(specialMessage : String, className : String, functionName : String) : String {
        return this.put_String_String_String_Exception(specialMessage, className, functionName, null);
    }

    // synchronized
    public function put_String_String_String_Exception(specialMessage : String, className : String, functionName : String, exception : haxe.Exception) : String {
        try {
            var data : String = this.logFormatUtil.get(specialMessage, className, functionName, exception);
            this.showDialog(data);
            trace(data);
            return data;
        } catch (e : haxe.Exception) {
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, "put", e);
            return "Logging Error";
        }
    }

}

