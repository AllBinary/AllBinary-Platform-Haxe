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

//import java.awt.Color;
//import java.awt.Point;
//import java.awt.image.BufferedImage;
import jre.util.HashMap;
import org.allbinary.data.tree.dom.DomNodeHelper;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.allbinary.graphics.color.ColorCacheFactory;
import org.allbinary.graphics.color.ColorCacheable;
import org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.cache.AutomaticCacheInterface;
import org.allbinary.media.image.analysis.ColorRange;
import org.allbinary.media.image.analysis.ColorRangeInterface;
import org.allbinary.media.image.cache.BufferedImageFrameCacheable;
import org.allbinary.string.CommonSeps;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

class ColorAtActionScriptCondition extends BasicProfileActionScriptCondition implements ColorAtActionScriptConditionInterface {
    public var logUtil_ColorAtActionScriptCondition : LogUtil;
    private var colorAtActionScriptConditionJPanel : ColorAtActionScriptConditionJPanel = null;
    private var point : Point;
    private var colorRangeInterface : ColorRangeInterface;
    private static final NAME : String = "If Color At";
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(ColorAtActionScriptCondition);
        if (args.length == 1) {
            final node : Node = args[0];
            super(ColorAtActionScriptCondition.NAME, node);
        this.logUtil_ColorAtActionScriptCondition = LogUtil.getInstance();
        this.colorRangeInterface = (cast new ColorRange() : ColorRangeInterface);
            this._newColorAtActionScriptCondition0(node);
        }
        else if (args.length == 0) {
            super(ColorAtActionScriptCondition.NAME);
        this.logUtil_ColorAtActionScriptCondition = LogUtil.getInstance();
        this.colorRangeInterface = (cast new ColorRange() : ColorRangeInterface);
            this._newColorAtActionScriptCondition1();
        }
    }

    private function _newColorAtActionScriptCondition0(node : Node) : Void {
        this.point = new Point(0, 0);
        var actionNode : Node = DomSearchHelper.getNode(ColorAtActionScriptConditionData.NAME, node.getChildNodes());
        if (actionNode != null) {
            var nodeList : NodeList = actionNode.getChildNodes();
            for (index in 0...nodeList.getLength()) {
                var childNode : Node = nodeList.item(index);
                if (jre.lang.JavaObject.compareTo(childNode.getNodeName(), ColorAtActionScriptConditionData.LOCATION_X) == 0) {
                    var locationX : String = DomNodeHelper.getTextNodeValue(childNode);
                    this.point.x = jre.lang.Integer.valueOf(locationX);
                } else if (jre.lang.JavaObject.compareTo(childNode.getNodeName(), ColorAtActionScriptConditionData.LOCATION_Y) == 0) {
                    var locationY : String = DomNodeHelper.getTextNodeValue(childNode);
                    this.point.y = jre.lang.Integer.valueOf(locationY);
                } else if (jre.lang.JavaObject.compareTo(childNode.getNodeName(), ColorAtActionScriptConditionData.MIN_RED) == 0) {
                    var string : String = DomNodeHelper.getTextNodeValue(childNode);
                    this.getColorRangeInterface().setMinRed(jre.lang.Integer.valueOf(string));
                } else if (jre.lang.JavaObject.compareTo(childNode.getNodeName(), ColorAtActionScriptConditionData.MAX_RED) == 0) {
                    var string : String = DomNodeHelper.getTextNodeValue(childNode);
                    this.getColorRangeInterface().setMaxRed(jre.lang.Integer.valueOf(string));
                } else if (jre.lang.JavaObject.compareTo(childNode.getNodeName(), ColorAtActionScriptConditionData.MIN_GREEN) == 0) {
                    var string : String = DomNodeHelper.getTextNodeValue(childNode);
                    this.getColorRangeInterface().setMinGreen(jre.lang.Integer.valueOf(string));
                } else if (jre.lang.JavaObject.compareTo(childNode.getNodeName(), ColorAtActionScriptConditionData.MAX_GREEN) == 0) {
                    var string : String = DomNodeHelper.getTextNodeValue(childNode);
                    this.getColorRangeInterface().setMaxGreen(jre.lang.Integer.valueOf(string));
                } else if (jre.lang.JavaObject.compareTo(childNode.getNodeName(), ColorAtActionScriptConditionData.MIN_BLUE) == 0) {
                    var string : String = DomNodeHelper.getTextNodeValue(childNode);
                    this.getColorRangeInterface().setMinBlue(jre.lang.Integer.valueOf(string));
                } else if (jre.lang.JavaObject.compareTo(childNode.getNodeName(), ColorAtActionScriptConditionData.MAX_BLUE) == 0) {
                    var string : String = DomNodeHelper.getTextNodeValue(childNode);
                    this.getColorRangeInterface().setMaxBlue(jre.lang.Integer.valueOf(string));
                }
            }
        } else {
            throw new jre.lang.JavaException("Color At Action Script Condition Node Null");
        }
        this.init();
    }

    private function _newColorAtActionScriptCondition1() : Void {
        this.point = new Point(0, 0);
        this.init();
    }

    private override function init() : Void {
        this.colorAtActionScriptConditionJPanel = new ColorAtActionScriptConditionJPanel(this);
    }

    public function getPoint() : Point {
        return this.point;
    }

    public function setPoint(point : Point) : Void {
        this.point = point;
    }

    public override function showDialog() : Void {
        this.colorAtActionScriptConditionJPanel.getColorAtActionJDialog().setVisible(true);
    }

    public function toHashMap() : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(ColorAtActionScriptConditionData.LOCATION_X, Std.string(this.getPoint().x));
        hashMap.put(ColorAtActionScriptConditionData.LOCATION_Y, Std.string(this.getPoint().y));
        hashMap.put(ColorAtActionScriptConditionData.MIN_RED, Std.string(this.getColorRangeInterface().getMinRed()));
        hashMap.put(ColorAtActionScriptConditionData.MAX_RED, Std.string(this.getColorRangeInterface().getMaxRed()));
        hashMap.put(ColorAtActionScriptConditionData.MIN_GREEN, Std.string(this.getColorRangeInterface().getMinGreen()));
        hashMap.put(ColorAtActionScriptConditionData.MAX_GREEN, Std.string(this.getColorRangeInterface().getMaxGreen()));
        hashMap.put(ColorAtActionScriptConditionData.MIN_BLUE, Std.string(this.getColorRangeInterface().getMinBlue()));
        hashMap.put(ColorAtActionScriptConditionData.MAX_BLUE, Std.string(this.getColorRangeInterface().getMaxBlue()));
        this.logUtil_ColorAtActionScriptCondition.putF("HashMap: " + Std.string(hashMap), this, "toHashMap()");
        return hashMap;
    }

    // throws Exception
    public override function toXmlNode(document : Document) : Node {
        var node : Node = super.toXmlNode(document);
        node.appendChild(ModDomHelper.createNodeWithValueNodes(document, ColorAtActionScriptConditionData.NAME, this.toHashMap()));
        return node;
    }

    public override function shouldProcess(...args : Dynamic) : Dynamic {
        if (args.length == 1 && jre.lang.JavaNumber.isLongArg(args[0])) {
            return this.shouldProcess_long(args[0]);
        }
        return super.shouldProcess(...args);
    }

    // throws Exception
    public function shouldProcess_long(frame : haxe.Int64) : Bool {
        var capturedBufferedImageCacheable : BufferedImageFrameCacheable = (cast ((cast CapturedBufferedImagesCacheSingleton.getInstance() : AutomaticCacheInterface)).get((frame)) : BufferedImageFrameCacheable);
        var bufferedImage : BufferedImage = capturedBufferedImageCacheable.getBufferedImage();
        var automaticCacheInterface : AutomaticCacheInterface = ColorCacheFactory.getInstance();
        var colorInteger : Null<Int> = jre.lang.Integer.valueOf(bufferedImage.getRGB(this.getPoint().x, this.getPoint().y));
        var colorCacheable : ColorCacheable = (cast automaticCacheInterface.get(colorInteger) : ColorCacheable);
        var color : Color = colorCacheable.getColor();
        if (this.colorRangeInterface.isInRange(color)) {
            return super.shouldProcess(frame);
        }
        return false;
    }

    public function log() : Void {
        final message : String = Std.string(new StringMaker().append("getPoint(): ").append(Std.string(this.getPoint())).append(CommonSeps.getInstance().NEW_LINE).append(Std.string(this.getColorRangeInterface())));
        this.logUtil_ColorAtActionScriptCondition.putF(message, this, "log");
    }

    public function getColorRangeInterface() : ColorRangeInterface {
        return this.colorRangeInterface;
    }

    public function setColorRangeInterface(colorRangeInterface : ColorRangeInterface) : Void {
        this.colorRangeInterface = colorRangeInterface;
    }

}

