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
package org.allbinary.input.automation.module.actions.script.condition.processors.output;

import jre.util.HashMap;
import org.allbinary.data.tree.dom.DomNodeHelper;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

class ImageActionScriptOutput extends BasicProfileActionScriptOutput implements ImageActionScriptOutputInterface {
    public var logUtil_ImageActionScriptOutput : LogUtil;
    private static final NAME : String = "Captures";
    private var saved : Bool;
    private var display : Bool;
    private var imageTypes : ImageTypes = null;
    private var actionScriptOutputJPanel : ImageActionScriptOutputJPanel;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(ImageActionScriptOutput);
        if (args.length == 1) {
            final node : Node = args[0];
            super(NAME, node);
        this.logUtil_ImageActionScriptOutput = LogUtil.getInstance();
        this.saved = false;
        this.display = false;
            this._newImageActionScriptOutput0(node);
        }
        else if (args.length == 0) {
            super(NAME);
        this.logUtil_ImageActionScriptOutput = LogUtil.getInstance();
        this.saved = false;
        this.display = false;
            this._newImageActionScriptOutput1();
        }
    }

    private function _newImageActionScriptOutput0(node : Node) : Void {
        this.logUtil_ImageActionScriptOutput.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        var actionNode : Node = DomSearchHelper.getNode(ImageActionScriptOutputData.NAME, node.getChildNodes());
        if (actionNode != null) {
            var nodeList : NodeList = actionNode.getChildNodes();
            for (index in 0...nodeList.getLength()) {
                var childNode : Node = nodeList.item(index);
                if (jre.lang.JavaObject.compareTo(childNode.getNodeName(), ImageActionScriptOutputData.SAVE) == 0) {
                    var booleanString : String = DomNodeHelper.getTextNodeValue(childNode);
                    this.setSaved(jre.lang.JavaObject.booleanValue(booleanString));
                } else if (jre.lang.JavaObject.compareTo(childNode.getNodeName(), ImageActionScriptOutputData.DISPLAY) == 0) {
                    var booleanString : String = DomNodeHelper.getTextNodeValue(childNode);
                    this.setSaved(jre.lang.JavaObject.booleanValue(booleanString));
                } else if (jre.lang.JavaObject.compareTo(childNode.getNodeName(), ImageActionScriptOutputData.TYPES) == 0) {
                    this.setImageTypes(new ImageTypes(childNode));
                } else {
                    throw new jre.lang.JavaException("Action Script Output Unknown Node");
                }
            }
        } else {
            throw new jre.lang.JavaException("Action Script Output Node Null");
        }
        this.setAllowsChildren(false);
        this.actionScriptOutputJPanel = new ImageActionScriptOutputJPanel(this);
    }

    private function _newImageActionScriptOutput1() : Void {
        this.setImageTypes(new ImageTypes());
        this.setAllowsChildren(false);
        this.actionScriptOutputJPanel = new ImageActionScriptOutputJPanel(this);
    }

    public function getActionScriptOutputJPanel() : ImageActionScriptOutputJPanel {
        return this.actionScriptOutputJPanel;
    }

    public function toHashMap() : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(ImageActionScriptOutputData.DISPLAY, Std.string(this.isDisplay()));
        hashMap.put(ImageActionScriptOutputData.SAVE, Std.string(this.isSaved()));
        this.logUtil_ImageActionScriptOutput.putF("HashMap: " + Std.string(hashMap), this, "toHashMap()");
        return hashMap;
    }

    // throws Exception
    public override function toXmlNode(document : Document) : Node {
        var node : Node = super.toXmlNode(document);
        var newNode : Node = ModDomHelper.createNodeWithValueNodes(document, ImageActionScriptOutputData.NAME, this.toHashMap());
        newNode.appendChild(this.getImageTypes().toXmlNode(document));
        node.appendChild(newNode);
        return node;
    }

    // throws Exception
    public override function process(frame : Null<haxe.Int64>) : Void {
        ImageActionScriptOutputProcessor.process(this, frame);
    }

    public override function showDialog() : Void {
        this.actionScriptOutputJPanel.getCapturedImageActionJDialog().setVisible(true);
    }

    public function isSaved() : Bool {
        return this.saved;
    }

    public function setSaved(saved : Bool) : Void {
        this.saved = saved;
    }

    public function isDisplay() : Bool {
        return this.display;
    }

    public function setDisplay(display : Bool) : Void {
        this.display = display;
    }

    public function future_toString() : String {
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(" Is Save: ");
        stringBuffer.appendboolean(this.isSaved());
        stringBuffer.append(" Is Display: ");
        stringBuffer.appendboolean(this.isDisplay());
        stringBuffer.append(" ");
        stringBuffer.append(Std.string(this.getImageTypes()));
        return Std.string(stringBuffer);
    }

    public function log() : Void {
        this.logUtil_ImageActionScriptOutput.putF(this.future_toString(), this, "log");
    }

    public function getImageTypes() : ImageTypes {
        return this.imageTypes;
    }

    public function setImageTypes(imageTypes : ImageTypes) : Void {
        this.imageTypes = imageTypes;
    }

}

