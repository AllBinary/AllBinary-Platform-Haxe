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

//import java.awt.Point;
//import java.awt.event.InputEvent;
import jre.util.HashMap;
import org.allbinary.data.tree.dom.DomNodeHelper;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.java.bool.BooleanFactory;
import org.allbinary.logic.string.StringMaker;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

class MouseActionScriptInput extends BasicProfileActionScriptInput implements MouseActionScriptInputInterface {
    public var logUtil_MouseActionScriptInput : LogUtil;
    private var point : Point;
    private var buttons : Int = 0;
    private static final NAME : String = "Mouse";
    private var mouseActionScriptInputJPanel : MouseActionScriptInputJPanel;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(MouseActionScriptInput);
        if (args.length == 1) {
            final node : Node = args[0];
            super(NAME, node);
        this.logUtil_MouseActionScriptInput = LogUtil.getInstance();
            this._newMouseActionScriptInput0(node);
        }
        else if (args.length == 0) {
            super(NAME);
        this.logUtil_MouseActionScriptInput = LogUtil.getInstance();
            this._newMouseActionScriptInput1();
        }
    }

    private function _newMouseActionScriptInput0(node : Node) : Void {
        this.logUtil_MouseActionScriptInput.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.point = new Point();
        var actionNode : Node = DomSearchHelper.getNode(MouseActionScriptInputData.NAME, node.getChildNodes());
        if (actionNode != null) {
            var nodeList : NodeList = actionNode.getChildNodes();
            for (index in 0...nodeList.getLength()) {
                var childNode : Node = nodeList.item(index);
                if (jre.lang.JavaObject.compareTo(childNode.getNodeName(), MouseActionScriptInputData.BUTTONS) == 0) {
                    var buttons : String = DomNodeHelper.getTextNodeValue(childNode);
                    this.setButtonClicks(jre.lang.JavaObject.intValue(jre.lang.Integer.valueOf(buttons)));
                } else if (jre.lang.JavaObject.compareTo(childNode.getNodeName(), MouseActionScriptInputData.MOVE) == 0) {
                    var mouseXNode : Node = DomSearchHelper.getNode(MouseActionScriptInputData.MOVE_X, childNode.getChildNodes());
                    var mouseXString : String = DomNodeHelper.getTextNodeValue(mouseXNode);
                    var mouseXInteger : Null<Int> = jre.lang.Integer.valueOf(mouseXString);
                    var mouseYNode : Node = DomSearchHelper.getNode(MouseActionScriptInputData.MOVE_Y, childNode.getChildNodes());
                    var mouseYString : String = DomNodeHelper.getTextNodeValue(mouseYNode);
                    var mouseYInteger : Null<Int> = jre.lang.Integer.valueOf(mouseYString);
                    var newPoint : Point = new Point(jre.lang.JavaNumber.toInt(mouseXInteger), jre.lang.JavaNumber.toInt(mouseYInteger));
                    this.setPoint(newPoint);
                } else {
                    throw new jre.lang.JavaException("Action Script Input Unknown Node");
                }
            }
        } else {
            throw new jre.lang.JavaException("Action Script Input Node Null");
        }
        this.setAllowsChildren(false);
        this.mouseActionScriptInputJPanel = new MouseActionScriptInputJPanel(this);
    }

    private function _newMouseActionScriptInput1() : Void {
        this.point = new Point();
        this.setAllowsChildren(false);
        this.mouseActionScriptInputJPanel = new MouseActionScriptInputJPanel(this);
    }

    public function setPoint(point : Point) : Void {
        this.point = point;
    }

    public function getPoint() : Point {
        return this.point;
    }

    public function getButtonClicks() : Int {
        return this.buttons;
    }

    public function setButtonClicks(buttons : Int) : Void {
        this.buttons = buttons;
    }

    public override function showDialog() : Void {
        this.mouseActionScriptInputJPanel.getMouseActionJDialog().setVisible(true);
    }

    public function toHashMap() : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(MouseActionScriptInputData.BUTTONS, Std.string(this.getButtonClicks()));
        this.logUtil_MouseActionScriptInput.putF("HashMap: " + Std.string(hashMap), this, "toHashMap()");
        return hashMap;
    }

    // throws Exception
    public override function toXmlNode(document : Document) : Node {
        var node : Node = super.toXmlNode(document);
        var mouseNode : Node = ModDomHelper.createNodeWithValueNodes(document, MouseActionScriptInputData.NAME, this.toHashMap());
        node.appendChild(mouseNode);
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(MouseActionScriptInputData.MOVE_X, Std.string(this.getPoint().x));
        hashMap.put(MouseActionScriptInputData.MOVE_Y, Std.string(this.getPoint().y));
        mouseNode.appendChild(ModDomHelper.createNodeWithValueNodes(document, MouseActionScriptInputData.MOVE, hashMap));
        return node;
    }

    // throws Exception
    public override function process(frame : Null<haxe.Int64>) : Void {
        MouseInputAutomationProcessor.process(this);
    }

    public function log() : Void {
        var buttonStringBuffer : StringMaker = new StringMaker();
        buttonStringBuffer.append("1: ");
        final booleanFactory : BooleanFactory = BooleanFactory.getInstance();
        if ((this.getButtonClicks() & InputEvent.BUTTON1_MASK) != 0) {
            buttonStringBuffer.append(booleanFactory.TRUE_STRING);
        } else {
            buttonStringBuffer.append(booleanFactory.FALSE_STRING);
        }
        buttonStringBuffer.append(" 2: ");
        if ((this.getButtonClicks() & InputEvent.BUTTON2_MASK) != 0) {
            buttonStringBuffer.append(booleanFactory.TRUE_STRING);
        } else {
            buttonStringBuffer.append(booleanFactory.FALSE_STRING);
        }
        buttonStringBuffer.append(" 3: ");
        if ((this.getButtonClicks() & InputEvent.BUTTON3_MASK) != 0) {
            buttonStringBuffer.append(booleanFactory.TRUE_STRING);
        } else {
            buttonStringBuffer.append(booleanFactory.FALSE_STRING);
        }
        this.logUtil_MouseActionScriptInput.putF("Input Type: " + this.getInputRobotInterface().getName() + " Point: " + this.getPoint() + " Buttons Clicked: " + Std.string(buttonStringBuffer), this, "log");
    }

}

