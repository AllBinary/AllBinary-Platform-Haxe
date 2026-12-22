/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
package org.allbinary.graphics.displayable.screen;

import javax.microedition.lcdui.Command;
import javax.microedition.lcdui.CommandListener;
import javax.microedition.lcdui.Form;
import javax.microedition.lcdui.NullCommandListener;
import org.allbinary.canvas.Processor;
import org.allbinary.game.displayable.canvas.MenuListener;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.displayable.command.MyCommandInterface;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.StdUtil;
import org.allbinary.util.ABStack;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class CommandForm extends Form implements MyCommandInterface implements MenuListener {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_COMMAND_FORM = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_COMMAND_FORM : Any;
    private static function get_NULL_COMMAND_FORM() : Any { ensureJavaStaticFields(); return jvalue_NULL_COMMAND_FORM; }
    private static function set_NULL_COMMAND_FORM(v : Any) : Any { ensureJavaStaticFields(); return jvalue_NULL_COMMAND_FORM = v; }
    private static var NULL_COMMAND_FORM(get, set) : Any
    #else
    private static var NULL_COMMAND_FORM : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getNullCommandForm() : CommandForm {
        if (CommandForm.NULL_COMMAND_FORM == NullUtil.getInstance().NULL_OBJECT) {
            CommandForm.NULL_COMMAND_FORM = new CommandForm(NullCommandListener.NULL_COMMAND_LISTENER, StringUtil.getInstance().EMPTY_STRING, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return (cast CommandForm.NULL_COMMAND_FORM : CommandForm);
    }

    public final logUtil : LogUtil;
    public final commonStrings : CommonStrings;
    private final repaintProcessor : Processor;
    private var commandStack : ABStack<Any>;
    public function new(commandListener : CommandListener, formTitle : String, backgrounBasicColor : BasicColor, foregroundBasicColor : BasicColor) {
        super(formTitle);
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.repaintProcessor = ScreenRepaintProcessorFactory.getInstance().create(this);
        this.commandStack = StdUtil.getInstance().createStack();
        try {
            this.repaintProcessor.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

    public function initCommands(cmdListener : CommandListener) : Void {
    }

    public function open() : Void {
        this.logUtil.putF(this.commonStrings.START, this, "open");
    }

    // throws Exception
    public function close() : Void {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CLOSE);
    }

    // throws Exception
    public function update() : Void {
        this.repaintProcessor.process();
    }

    public function getSourceId() : Int {
        return 0;
    }

    public override function addCommand(command : Command) : Void {
        this.commandStack.push(command);
        super.addCommand(command);
    }

    public function removeAllCommands() : Void {
        final size : Int = this.commandStack.size();
        for (index in 0...size) {
            super.removeCommand((cast this.commandStack.pop() : Command));
        }
    }

}

