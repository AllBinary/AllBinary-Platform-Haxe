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

import javax.microedition.lcdui.TextField;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.ABHashtable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameConfigurationTextInput {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_hashtable = StdUtil.getInstance().createHashtable();
            jvalue_SIMULATOR_IP = new GameConfigurationTextInput("IP: ", "192.168.1.3");
            jvalue_SIMULATOR_PORT = new GameConfigurationTextInput("Port: ", "8010");
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_hashtable : ABHashtable<Any, Any>;
    private static function get_hashtable() : ABHashtable<Any, Any> { ensureJavaStaticFields(); return jvalue_hashtable; }
    private static function set_hashtable(v : ABHashtable<Any, Any>) : ABHashtable<Any, Any> { ensureJavaStaticFields(); return jvalue_hashtable = v; }
    private static var hashtable(get, set) : ABHashtable<Any, Any>
    #else
    private static var hashtable : ABHashtable<Any, Any> = StdUtil.getInstance().createHashtable()
    #end
    ;
    #if cpp
    private static var jvalue_SIMULATOR_IP : GameConfigurationTextInput;
    private static function get_SIMULATOR_IP() : GameConfigurationTextInput { ensureJavaStaticFields(); return jvalue_SIMULATOR_IP; }
    private static function set_SIMULATOR_IP(v : GameConfigurationTextInput) : GameConfigurationTextInput { ensureJavaStaticFields(); return jvalue_SIMULATOR_IP = v; }
    public static var SIMULATOR_IP(get, set) : GameConfigurationTextInput
    #else
    public static var SIMULATOR_IP : GameConfigurationTextInput = new GameConfigurationTextInput("IP: ", "192.168.1.3")
    #end
    ;
    #if cpp
    private static var jvalue_SIMULATOR_PORT : GameConfigurationTextInput;
    private static function get_SIMULATOR_PORT() : GameConfigurationTextInput { ensureJavaStaticFields(); return jvalue_SIMULATOR_PORT; }
    private static function set_SIMULATOR_PORT(v : GameConfigurationTextInput) : GameConfigurationTextInput { ensureJavaStaticFields(); return jvalue_SIMULATOR_PORT = v; }
    public static var SIMULATOR_PORT(get, set) : GameConfigurationTextInput
    #else
    public static var SIMULATOR_PORT : GameConfigurationTextInput = new GameConfigurationTextInput("Port: ", "8010")
    #end
    ;
    private var label : String = StringUtil.getInstance().EMPTY_STRING;
    private var text : String = StringUtil.getInstance().EMPTY_STRING;
    public function new(label : String, text : String) {
        this.setText(text);
        this.setLabel(label);
        GameConfigurationTextInput.hashtable.put(this.getLabel(), this);
    }

    public static function update(textField : TextField) : Void {
        final anyType : Any = (cast textField.getLabel() : Any);
        var gameConfigurationTextInput : GameConfigurationTextInput = (cast GameConfigurationTextInput.hashtable.get(anyType) : GameConfigurationTextInput);
        gameConfigurationTextInput.setText(textField.getString());
    }

    public function setText(text : String) : Void {
        this.text = text;
    }

    public function getText() : String {
        return this.text;
    }

    public function setLabel(label : String) : Void {
        this.label = label;
    }

    public function getLabel() : String {
        return this.label;
    }

    public static function getHashtable() : ABHashtable<Any, Any> {
        return GameConfigurationTextInput.hashtable;
    }

}

