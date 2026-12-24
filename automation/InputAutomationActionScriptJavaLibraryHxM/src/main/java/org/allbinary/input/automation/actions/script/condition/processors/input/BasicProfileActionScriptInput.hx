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
package org.allbinary.input.automation.actions.script.condition.processors.input;

import jre.util.HashMap;
import jre.util.Iterator;
import jre.util.Set;
import org.allbinary.data.tree.dom.DomNodeHelper;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessor;
import org.allbinary.input.automation.robot.InputRobotFactory;
import org.allbinary.input.automation.robot.InputRobotInterface;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.ABHashtable;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

class BasicProfileActionScriptInput extends BasicProfileActionScriptProcessor implements ProfileActionScriptInputInterface {
    public var logUtil_BasicProfileActionScriptInput : LogUtil;
    private var inputRobotInterface : InputRobotInterface = null;
    private var time : Int = 0;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(BasicProfileActionScriptInput);
        if (args.length == 2) {
            final label : String = args[0];
            final node : Node = args[1];
            super(label, node);
        this.logUtil_BasicProfileActionScriptInput = LogUtil.getInstance();
            this._newBasicProfileActionScriptInput0(label, node);
        }
        else if (args.length == 1) {
            final label : String = args[0];
            super(label);
        this.logUtil_BasicProfileActionScriptInput = LogUtil.getInstance();
            this._newBasicProfileActionScriptInput1(label);
        }
    }

    private function _newBasicProfileActionScriptInput0(label : String, node : Node) : Void {
        this.logUtil_BasicProfileActionScriptInput.putF(jre.lang.JavaField.text(this.commonStrings.START) + label, this, this.commonStrings.CONSTRUCTOR);
        final actionNode : Node = DomSearchHelper.getNode(GenericProfileActionScriptInputData.TYPE, node.getChildNodes());
        final inputTypeString : String = DomNodeHelper.getTextNodeValue(actionNode);
        final timeNode : Node = DomSearchHelper.getNodeNoThrow(GenericProfileActionScriptInputData.DELAY, node.getChildNodes());
        if (timeNode != null) {
            final delayString : String = DomNodeHelper.getTextNodeValue(timeNode);
            this.setTime(jre.lang.JavaObject.intValue(jre.lang.Integer.valueOf(delayString)));
        } else {
            this.setTime(0);
        }
        this.setInputRobotInterface(InputRobotFactory.getInstance().get(inputTypeString));
    }

    private function _newBasicProfileActionScriptInput1(label : String) : Void {
        this.logUtil_BasicProfileActionScriptInput.putF(jre.lang.JavaField.text(this.commonStrings.START) + label, this, this.commonStrings.CONSTRUCTOR);
        final inputRobotFactory : InputRobotFactory = InputRobotFactory.getInstance();
        final hashtable : ABHashtable<Any, Any> = (cast inputRobotFactory.get() : ABHashtable<Any, Any>);
        final set : Set<Dynamic> = hashtable.keySet();
        final iterator : Iterator<Dynamic> = set.iterator();
        this.setInputRobotInterface(inputRobotFactory.get_String((cast iterator.next() : String)));
        this.setTime(0);
    }

    public function getTime() : Int {
        return this.time;
    }

    public function setTime(time : Int) : Void {
        this.time = time;
    }

    public function BasicProfileActionScriptInput_toHashMap() : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(GenericProfileActionScriptInputData.TYPE, this.getInputRobotInterface().getName());
        hashMap.put(GenericProfileActionScriptInputData.DELAY, Std.string(this.getTime()));
        this.logUtil_BasicProfileActionScriptInput.putF("HashMap: " + Std.string(hashMap), this, "toHashMap()");
        return hashMap;
    }

    // throws Exception
    public override function toXmlNode(document : Document) : Node {
        var node : Node = ModDomHelper.createNodeWithValueNodes(document, GenericProfileActionScriptInputData.NAME, this.BasicProfileActionScriptInput_toHashMap());
        return node;
    }

    public function setInputRobotInterface(inputRobotInterface : InputRobotInterface) : Void {
        this.inputRobotInterface = inputRobotInterface;
    }

    public function getInputRobotInterface() : InputRobotInterface {
        return this.inputRobotInterface;
    }

    public function toString() : String {
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(super.toString());
        stringBuffer.append(" Input Type: ");
        if (this.getInputRobotInterface() != null) {
            stringBuffer.append(this.getInputRobotInterface().getName());
        } else {
            stringBuffer.append(StringUtil.getInstance().NULL_STRING);
        }
        stringBuffer.append(" Time: ");
        stringBuffer.appendlong(haxe.Int64.ofInt(this.getTime()));
        return Std.string(stringBuffer);
    }

}

