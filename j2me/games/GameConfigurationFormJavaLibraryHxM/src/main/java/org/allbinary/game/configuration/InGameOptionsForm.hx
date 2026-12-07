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
package org.allbinary.game.configuration;

import javax.microedition.lcdui.Choice;
import javax.microedition.lcdui.Command;
import javax.microedition.lcdui.CommandListener;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.configuration.feature.GameFeatureFormUtil;
import org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.displayable.screen.CommandForm;
import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class InGameOptionsForm extends CommandForm {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_DISPLAY = new Command("Options In Game", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
            jvalue_SAVE = new Command("Save", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
            jvalue_DEFAULT = new Command("Default", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_DISPLAY : Command;
    private static function get_DISPLAY() : Command { ensureJavaStaticFields(); return jvalue_DISPLAY; }
    public static var DISPLAY(get, never) : Command
    #else
    public static final DISPLAY : Command = new Command("Options In Game", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
    #end
    ;
    #if cpp
    private static var jvalue_SAVE : Command;
    private static function get_SAVE() : Command { ensureJavaStaticFields(); return jvalue_SAVE; }
    public static var SAVE(get, never) : Command
    #else
    public static final SAVE : Command = new Command("Save", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
    #end
    ;
    #if cpp
    private static var jvalue_DEFAULT : Command;
    private static function get_DEFAULT() : Command { ensureJavaStaticFields(); return jvalue_DEFAULT; }
    public static var DEFAULT(get, never) : Command
    #else
    public static final DEFAULT : Command = new Command("Default", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
    #end
    ;
    public function new(commandListener : CommandListener, title : String, backgrounBasicColor : BasicColor, foregroundBasicColor : BasicColor) {
        super(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        final gameFeatureFormUtil : GameFeatureFormUtil = GameFeatureFormUtil.getInstance();
        gameFeatureFormUtil.addChoiceGroup(this, InGameFeatureChoiceGroups.getExclusiveInstance().get(), javax.microedition.lcdui.Choice.ChoiceFields.EXCLUSIVE);
        gameFeatureFormUtil.addChoiceGroup(this, InGameFeatureChoiceGroups.getMultipleInstance().get(), javax.microedition.lcdui.Choice.ChoiceFields.MULTIPLE);
        this.initCommands(commandListener);
    }

    public override function initCommands(cmdListener : CommandListener) : Void {
        this.removeAllCommands();
        this.addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS);
        this.addCommand(InGameOptionsForm.DEFAULT);
        this.setCommandListener(cmdListener);
    }

}

