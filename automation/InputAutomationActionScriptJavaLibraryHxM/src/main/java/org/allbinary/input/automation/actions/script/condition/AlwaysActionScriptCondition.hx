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
package org.allbinary.input.automation.actions.script.condition;

import jre.util.HashMap;
import org.allbinary.data.tree.dom.DomNodeHelper;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

class AlwaysActionScriptCondition extends BasicProfileActionScriptCondition implements AlwaysActionScriptConditionInterface {
    public var logUtil_AlwaysActionScriptCondition : LogUtil;
    private var alwaysActionScriptConditionJPanel : AlwaysActionScriptConditionJPanel = null;
    private var isOn : Bool = false;
    private static final NAME : String = "Always On/Off";
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(AlwaysActionScriptCondition);
        if (args.length == 1) {
            final node : Node = args[0];
            super(AlwaysActionScriptCondition.NAME, node);
        this.logUtil_AlwaysActionScriptCondition = LogUtil.getInstance();
            this._newAlwaysActionScriptCondition0(node);
        }
        else if (args.length == 0) {
            super(AlwaysActionScriptCondition.NAME);
        this.logUtil_AlwaysActionScriptCondition = LogUtil.getInstance();
            this._newAlwaysActionScriptCondition1();
        }
    }

    private function _newAlwaysActionScriptCondition0(node : Node) : Void {
        var actionNode : Node = DomSearchHelper.getNode(AlwaysActionScriptConditionData.NAME, node.getChildNodes());
        if (actionNode != null) {
            var nodeList : NodeList = actionNode.getChildNodes();
            for (index in 0...nodeList.getLength()) {
                var childNode : Node = nodeList.item(index);
                if (jre.lang.JavaObject.compareTo(childNode.getNodeName(), AlwaysActionScriptConditionData.IS_ON) == 0) {
                    var booleanString : String = DomNodeHelper.getTextNodeValue(childNode);
                    this.setIsOn(jre.lang.JavaObject.booleanValue(booleanString));
                } else {
                    throw new jre.lang.JavaException("Action Script Condition Unknown Node");
                }
            }
        } else {
            throw new jre.lang.JavaException("Action Script Condition Node Null");
        }
        this.init();
    }

    private function _newAlwaysActionScriptCondition1() : Void {
        this.init();
    }

    private override function init() : Void {
        this.alwaysActionScriptConditionJPanel = new AlwaysActionScriptConditionJPanel(this);
    }

    public function isIsOn() : Bool {
        return this.isOn;
    }

    public function setIsOn(isOn : Bool) : Void {
        this.isOn = isOn;
    }

    public override function showDialog() : Void {
        this.alwaysActionScriptConditionJPanel.getAlwaysActionJDialog().setVisible(true);
    }

    public function toHashMap() : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(AlwaysActionScriptConditionData.IS_ON, Std.string(this.isIsOn()));
        this.logUtil_AlwaysActionScriptCondition.putF("HashMap: " + Std.string(hashMap), this, "toHashMap()");
        return hashMap;
    }

    // throws Exception
    public override function toXmlNode(document : Document) : Node {
        var node : Node = super.toXmlNode(document);
        node.appendChild(ModDomHelper.createNodeWithValueNodes(document, AlwaysActionScriptConditionData.NAME, this.toHashMap()));
        return node;
    }

    // throws Exception
    public override function shouldProcess_Long(frame : Null<haxe.Int64>) : Bool {
        if (this.isIsOn()) {
            return super.shouldProcess_Long(frame);
        }
        return false;
    }

    public function log() : Void {
        this.logUtil_AlwaysActionScriptCondition.putF("Is On: " + this.isIsOn(), this, "log");
    }

}

