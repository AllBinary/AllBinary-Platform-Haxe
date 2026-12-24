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
package org.allbinary.logic.java.help;

//import java.awt.Point;
import jre.awt.Dimension;
//import java.awt.event.ActionEvent;
import jre.io.File;
import jre.net.URI;
import jre.net.URL;
//import javax.help.CSH;
//import javax.help.HelpBroker;
//import javax.help.HelpSet;
//import javax.swing.JLabel;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class JavaHelpUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new JavaHelpUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : JavaHelpUtil;
    private static function get_instance() : JavaHelpUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : JavaHelpUtil
    #else
    private static final instance : JavaHelpUtil = new JavaHelpUtil()
    #end
    ;
    public static function getInstance() : JavaHelpUtil {
        return JavaHelpUtil.instance;
    }

    private final point : Point = new Point(0, 0);
    private final dimension : Dimension = new Dimension(640, 480);
    private var contextSensitiveHelpActionEvent : ActionEvent = new ActionEvent(new JLabel(), ActionEvent.ACTION_FIRST, null);
    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    public function new() {
    }

    public function getHelpSet(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], String))) {
            return this.getHelpSet_String(args[0]);
        }
        if (args.length == 1) {
            return this.getHelpSet_URL(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getHelpSet");
    }

    public function getHelpSet_String(filePath : String) : HelpSet {
        try {
            var helpSetURI : URI = new File(filePath).toURI();
            var helpSetURL : URL = helpSetURI.toURL();
            return this.getHelpSet_URL(helpSetURL);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, getInstance(), "set", e);
            return null;
        }
    }

    public function getHelpSet_URL(url : URL) : HelpSet {
        try {
            return new HelpSet(null, url);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, getInstance(), "set", e);
            return null;
        }
    }

    public function show(helpSet : HelpSet) : Void {
        try {
            var helpBroker : HelpBroker = helpSet.createHelpBroker();
            helpBroker.setLocation(this.point);
            helpBroker.setSize(this.dimension);
            new CSH_DisplayHelpFromSource(helpBroker).actionPerformed(this.contextSensitiveHelpActionEvent);
            this.logUtil.putF("CSH Action", getInstance(), "show");
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, getInstance(), "show", e);
        }
    }

    public static function main(args : haxe.ds.Vector<String>) : Void {
        try {
            var javaHelpUtil : JavaHelpUtil = JavaHelpUtil.getInstance();
            javaHelpUtil.show(javaHelpUtil.getHelpSet_String("G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"));
        } catch (e : haxe.Exception) {
        }
    }

}

