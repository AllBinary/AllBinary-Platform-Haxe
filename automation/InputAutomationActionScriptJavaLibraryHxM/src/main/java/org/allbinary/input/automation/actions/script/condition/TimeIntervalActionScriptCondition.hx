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
import org.allbinary.time.TimeDelayHelper;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

class TimeIntervalActionScriptCondition extends BasicProfileActionScriptCondition implements TimeIntervalActionScriptConditionInterface {
    public var logUtil_TimeIntervalActionScriptCondition : LogUtil;
    private var timeIntervalActionScriptConditionJPanel : TimeIntervalActionScriptConditionJPanel = null;
    private var timeHelper : TimeDelayHelper = null;
    private static final NAME : String = "Time Interval";
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(TimeIntervalActionScriptCondition);
        if (args.length == 1) {
            final node : Node = args[0];
            super(TimeIntervalActionScriptCondition.NAME, node);
        this.logUtil_TimeIntervalActionScriptCondition = LogUtil.getInstance();
            this._newTimeIntervalActionScriptCondition0(node);
        }
        else if (args.length == 0) {
            super(TimeIntervalActionScriptCondition.NAME);
        this.logUtil_TimeIntervalActionScriptCondition = LogUtil.getInstance();
            this._newTimeIntervalActionScriptCondition1();
        }
    }

    private function _newTimeIntervalActionScriptCondition0(node : Node) : Void {
        var actionNode : Node = DomSearchHelper.getNode(TimeIntervalActionScriptConditionData.NAME, node.getChildNodes());
        if (actionNode != null) {
            var nodeList : NodeList = actionNode.getChildNodes();
            for (index in 0...nodeList.getLength()) {
                var childNode : Node = nodeList.item(index);
                if (jre.lang.JavaObject.compareTo(childNode.getNodeName(), TimeIntervalActionScriptConditionData.TIME) == 0) {
                    var interval : String = DomNodeHelper.getTextNodeValue(childNode);
                    this.setTimeDelayHelper(new TimeDelayHelper(jre.lang.Integer.valueOf(interval)));
                } else {
                    throw new jre.lang.JavaException("Time Interval Action Script Condition Unknown Node");
                }
            }
        } else {
            throw new jre.lang.JavaException("Time Interval Action Script Condition Node Null");
        }
        this.init();
    }

    private function _newTimeIntervalActionScriptCondition1() : Void {
        this.setTimeDelayHelper(new TimeDelayHelper(0));
        this.init();
    }

    private override function init() : Void {
        this.timeIntervalActionScriptConditionJPanel = new TimeIntervalActionScriptConditionJPanel(this);
    }

    public override function showDialog() : Void {
        this.timeIntervalActionScriptConditionJPanel.getTimeIntervalActionJDialog().setVisible(true);
    }

    public function toHashMap() : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(TimeIntervalActionScriptConditionData.TIME, Std.string(this.timeHelper.delay));
        this.logUtil_TimeIntervalActionScriptCondition.putF("HashMap: " + Std.string(hashMap), this, "toHashMap()");
        return hashMap;
    }

    // throws Exception
    public override function toXmlNode(document : Document) : Node {
        var node : Node = super.toXmlNode(document);
        node.appendChild(ModDomHelper.createNodeWithValueNodes(document, TimeIntervalActionScriptConditionData.NAME, this.toHashMap()));
        return node;
    }

    public function log() : Void {
        this.logUtil_TimeIntervalActionScriptCondition.putF("Time Interval: " + jre.lang.JavaField.text(this.timeHelper.delay), this, "log");
    }

    public function getTimeDelayHelper() : TimeDelayHelper {
        return this.timeHelper;
    }

    public function setTimeDelayHelper(timeHelper : TimeDelayHelper) : Void {
        this.timeHelper = timeHelper;
    }

    // throws Exception
    public override function shouldProcess_Long(frame : Null<haxe.Int64>) : Bool {
        final timeHelper : TimeDelayHelper = this.getTimeDelayHelper();
        if (timeHelper.isTimeTNT()) {
            timeHelper.setStartTimeTNT();
            return super.shouldProcess_Long(frame);
        }
        return false;
    }

}

