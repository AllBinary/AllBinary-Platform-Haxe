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
package org.allbinary.graphics.j2me;

import org.allbinary.logic.communication.log.GuiLog;
import org.allbinary.logic.communication.log.LogUtil;

class GraphicsException extends jre.lang.JavaException {
    public var logUtil : LogUtil;
    private var guiLog : GuiLog;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(GraphicsException);
        if (args.length == 3 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "String" : (args[0] == null || Std.isOfType(args[0], String))) && (jdeclared != null && jdeclared[2] != null ? jdeclared[2] == "String" : (args[2] == null || Std.isOfType(args[2], String))) && !((jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "String" : (args[0] == null || Std.isOfType(args[0], String))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "String" : (args[1] == null || Std.isOfType(args[1], String))) && (jdeclared != null && jdeclared[2] != null ? jdeclared[2] == "String" : (args[2] == null || Std.isOfType(args[2], String))))) {
            final msg : String = args[0];
            final obj : Any = args[1];
            final method : String = args[2];
            super(msg);
        this.logUtil = LogUtil.getInstance();
        this.guiLog = GuiLog.getInstance();
            this._newGraphicsException0(msg, obj, method);
        }
        else if (args.length == 3) {
            final msg : String = args[0];
            final className : String = args[1];
            final method : String = args[2];
            super(msg);
        this.logUtil = LogUtil.getInstance();
        this.guiLog = GuiLog.getInstance();
            this._newGraphicsException1(msg, className, method);
        }
    }

    private function _newGraphicsException0(msg : String, obj : Any, method : String) : Void {
        try {
            this.guiLog.showDialog(msg);
            this.logUtil.put(msg, obj, method, this);
        } catch (e : haxe.Exception) {
        }
    }

    private function _newGraphicsException1(msg : String, className : String, method : String) : Void {
        try {
            this.guiLog.showDialog(msg);
            this.logUtil.put(msg, className, method, this);
        } catch (e : haxe.Exception) {
        }
    }

}

