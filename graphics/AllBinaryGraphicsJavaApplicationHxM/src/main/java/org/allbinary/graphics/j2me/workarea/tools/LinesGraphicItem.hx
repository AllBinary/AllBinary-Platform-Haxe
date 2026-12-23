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
package org.allbinary.graphics.j2me.workarea.tools;

//import java.awt.Color;
//import java.awt.Graphics2D;
//import java.awt.BasicStroke;
//import java.awt.Graphics;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
//import javax.swing.tree.DefaultMutableTreeNode;
//import javax.swing.tree.MutableTreeNode;
import org.allbinary.dom.DomHelper;
import org.allbinary.game.input.GameInputStrings;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.j2me.StatusFactory;
import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom;
import org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension;
import org.allbinary.graphics.pipeline.BasicGraphicsPipeline;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.math.PositionStrings;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.BasicArrayList;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import jre.awt.event.KeyEvent;
//import java.awt.event.MouseEvent;

class LinesGraphicItem implements GraphicItemInterface {
    public var logUtil : LogUtil = LogUtil.getInstance();
    private var commonStrings : CommonStrings = CommonStrings.getInstance();
    private var gameInputStrings : GameInputStrings = GameInputStrings.getInstance();
    private var treeNode : DefaultMutableTreeNode = null;
    private var pointTreeNodeVector : BasicArrayList = null;
    private var currentMousePoint : GPoint = null;
    private var fulcrumPoint : GPoint = null;
    private var active : Bool = false;
    private var theta : Float = 0.0;
    private static final RECT : String = "rect";
    private static final ARC : String = "arc";
    private static final STRING : String = "string";
    private static final CHAR : String = "char";
    private static final IMAGE : String = "image";
    private static var item : Int = 0;
    private var color : Color = new Color(jre.lang.JavaObject.intValue(BasicColorFactory.getInstance().WHITE));
    private var points : Points;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(LinesGraphicItem);
        if (args.length == 0) {
            this._newLinesGraphicItem0();
        }
        else if (args.length == 1) {
            final linesNode : Node = args[0];
            this._newLinesGraphicItem1(linesNode);
        }
    }

    private function _newLinesGraphicItem0() : Void {
        this.points = new Points();
        try {
            this.init();
            this.active = true;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

    private function _newLinesGraphicItem1(linesNode : Node) : Void {
        this.points = new Points();
        this.init();
        this.active = false;
        var lineNodes : BasicArrayList = DomHelper.getInstance().getWithoutTextNodes(linesNode.getChildNodes());
        var numberOfLines : Int = lineNodes.size();
        for (index in 0...numberOfLines) {
            var lineNode : Node = (cast lineNodes.get(index) : Node);
            var pointNodes : BasicArrayList = DomHelper.getInstance().getWithoutTextNodes(lineNode.getChildNodes());
            var pointOneNode : Node = DomHelper.getInstance().searchNodeList(PointsDomUtil.getInstance().POINTONE, pointNodes);
            this.addPoint(pointOneNode.getChildNodes());
            if (index == numberOfLines - 1) {
                var pointTwoNode : Node = DomHelper.getInstance().searchNodeList(PointsDomUtil.getInstance().POINTTWO, pointNodes);
                this.addPoint(pointTwoNode.getChildNodes());
            }
        }
        if (numberOfLines == 0) {
            throw new jre.lang.JavaException("Lines node does not contain a line");
        }
    }

    // throws Exception
    public function init() : Void {
        this.treeNode = new DefaultMutableTreeNode(PointsDomUtil.getInstance().LINES + LinesGraphicItem.item);
        jre.lang.JavaField.op(LinesGraphicItem.item++);
        this.points.init();
        this.pointTreeNodeVector = new BasicArrayListD();
        this.fulcrumPoint = PointFactory.getInstance().createXY(0, 0);
    }

    // throws Exception
    public function translate(x : Int, y : Int) : Void {
        StatusFactory.getInstance().setStatus("Translating: " + this.points.getPoints());
        var basicGraphicsPipeline : BasicGraphicsPipeline = new BasicGraphicsPipeline(this.points.getPoints());
        basicGraphicsPipeline.translate(x, y);
        this.points = new Points();
        this.points.addPoints(basicGraphicsPipeline.getMatrix());
    }

    public function setRotate(theta : Float) : Void {
        while (theta > 2 * Math.PI) {
            theta -= 2 * Math.PI;
        }
        while (theta < 0.0) {
            theta += 2 * Math.PI;
        }
        this.theta = theta;
    }

    public function addRotate(theta : Float) : Void {
        this.setRotate(this.theta + theta);
    }

    public function setAngle(angle : Float) : Void {
        this.setRotate(((angle) * Math.PI / 180));
    }

    public function addAngle(angle : Float) : Void {
        this.setRotate(this.theta + ((angle) * Math.PI / 180));
    }

    public function getTreeNode() : MutableTreeNode {
        return (cast this.treeNode : MutableTreeNode);
    }

    private static final NAME : String = "Line Tool";
    public function getName() : String {
        return LinesGraphicItem.NAME;
    }

    public static function getStaticName() : String {
        return LinesGraphicItem.NAME;
    }

    public function addPoint(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], NodeList))) {
            this.addPoint_NodeList(args[0]);
            return null;
        }
        if (args.length == 1) {
            this.addPoint_GPoint(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: addPoint");
    }

    // throws Exception
    // synchronized
    private function addPoint_NodeList(pointNodes : NodeList) : Void {
        var list : BasicArrayList = DomHelper.getInstance().getWithoutTextNodes(pointNodes);
        var xNode : Node = DomHelper.getInstance().searchNodeList(PositionStrings.getInstance().X, list);
        var xTextNode : Node = xNode.getFirstChild();
        var xInteger : Null<Int> = xTextNode.getNodeValue();
        var yNode : Node = DomHelper.getInstance().searchNodeList(PositionStrings.getInstance().Y, list);
        var yTextNode : Node = yNode.getFirstChild();
        var yInteger : Null<Int> = yTextNode.getNodeValue();
        var point : GPoint = PointFactory.getInstance().createXY(jre.lang.JavaNumber.toInt(xInteger), jre.lang.JavaNumber.toInt(yInteger));
        this.addPoint(point);
    }

    // synchronized
    public function addPoint_GPoint(point : GPoint) : Void {
        this.points.getPoints().add(point);
        this.logUtil.putF(Std.string(point), this, "addPoint");
        this.pointTreeNodeVector.add(new DefaultMutableTreeNode(Std.string(point)));
        this.treeNode.add((cast this.pointTreeNodeVector.get(this.pointTreeNodeVector.size() - 1) : DefaultMutableTreeNode));
    }

    // synchronized
    public function removePoint() : GPoint {
        var point : GPoint = null;
        if (this.points.getSize() > 0) {
            var lastPoint : Int = this.points.getSize() - 1;
            point = (cast this.points.getPoints().removeAt(lastPoint) : GPoint);
            var index : Int = this.pointTreeNodeVector.size() - 1;
            if (index > 0) {
                this.treeNode.remove((cast this.pointTreeNodeVector.get(index) : DefaultMutableTreeNode));
                this.pointTreeNodeVector.remove(index);
            }
        }
        return point;
    }

    public function isActive() : Bool {
        return this.active;
    }

    public function deactivate() : Void {
        this.active = false;
    }

    public function activate() : Void {
        this.active = true;
    }

    // throws Exception
    public function duplicatePoints(list : BasicArrayList) : Void {
        var size : Int = list.size();
        for (index in 0...size) {
            var point : GPoint = (cast list.get(index) : GPoint);
            if (point != null) {
                this.points.getPoints().add(PointFactory.getInstance().createXY(point.getX(), point.getY()));
                this.pointTreeNodeVector.add(new DefaultMutableTreeNode(Std.string(point)));
                this.treeNode.add((cast this.pointTreeNodeVector.get(this.pointTreeNodeVector.size() - 1) : DefaultMutableTreeNode));
            }
        }
    }

    // throws Exception
    public function duplicate() : GraphicItemInterface {
        var linesGraphicItem : LinesGraphicItem = new LinesGraphicItem();
        linesGraphicItem.duplicatePoints(this.points.getPoints());
        linesGraphicItem.deactivate();
        return linesGraphicItem;
    }

    public function getAngle() : Float {
        return ((this.theta) * 180 / Math.PI);
    }

    public function setFulcrumPoint(point : GPoint) : Void {
        this.fulcrumPoint = point;
    }

    public function paint(g : Graphics, canvasAngle : Null<Float>, dimension : IntegerDimension, x : Int, y : Int) : Void {
        try {
            var graphics : Graphics2D = (cast g : Graphics2D);
            graphics.setColor(getColor());
            graphics.setStroke(new BasicStroke(x));
            if (this.isActive() && this.currentMousePoint != null) {
                this.points.getPoints().add(this.currentMousePoint);
            }
            var tempPointVector : BasicArrayList = PointsUtil.getInstance().doTransforms(this.points.getPoints(), canvasAngle, PointFactory.getInstance().createXY(dimension.getWidth(), dimension.getHeight()));
            if (this.isActive() && this.currentMousePoint != null) {
                this.currentMousePoint = (cast this.points.getPoints().removeAt(this.points.getSize() - 1) : GPoint);
            }
            var size : Int = tempPointVector.size();
            var firstPoint : GPoint = null;
            if (size > 0) {
                firstPoint = (cast tempPointVector.get(0) : GPoint);
            }
            for (index in 1...size) {
                var secondPoint : GPoint = (cast tempPointVector.get(index) : GPoint);
                graphics.drawLine((firstPoint.getX() * x) - (Std.int(x / 4)), (firstPoint.getY() * y) - (Std.int(y / 4)), (secondPoint.getX() * x) - (Std.int(x / 4)), (secondPoint.getY() * y) - (Std.int(y / 4)));
                firstPoint = secondPoint;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e);
        }
    }

    // throws Exception
    public function toDom(canvasDom : CanvasDom) : Node {
        return PointsDomUtil.getInstance().toDom(canvasDom, this.points.getPoints());
    }

    public function isValid() : Bool {
        return this.points.isValid();
    }

    public function getPointsInterface() : Points {
        return this.points;
    }

    public function setPointsInterface(points : Points) : Void {
        this.points = points;
    }

    public function getColor() : Color {
        return this.color;
    }

    public function setColor(color : Color) : Void {
        this.color = color;
    }

    public function mouseClicked(mouseEvent : MouseEvent, x : Int, y : Int) : Void {
        try {
            var mousePoint : GPoint = PointFactory.getInstance().createXY(mouseEvent.getPoint().x, mouseEvent.getPoint().y);
            if ((mouseEvent.getModifiers() & mouseEvent.BUTTON1_MASK) == mouseEvent.BUTTON1_MASK) {
                var point : GPoint = PointFactory.getInstance().createXY(jre.lang.JavaNumber.divide(mousePoint.getX(), x), jre.lang.JavaNumber.divide(mousePoint.getY(), y));
                StatusFactory.getInstance().setStatus("Line Point Added: " + Std.string(point));
                this.addPoint(point);
            } else if ((mouseEvent.getModifiers() & mouseEvent.BUTTON3_MASK) == mouseEvent.BUTTON3_MASK) {
                StatusFactory.getInstance().setStatus("Line Point Removed");
                this.removePoint();
            }
            this.currentMousePoint = mousePoint;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e);
        }
    }

    public function mouseEntered(mouseEvent : MouseEvent) : Void {
    }

    public function mouseExited(mouseEvent : MouseEvent) : Void {
    }

    public function mousePressed(mouseEvent : MouseEvent, xPixelsPerCell : Int, yPixelsPerCell : Int) : Void {
    }

    public function mouseReleased(mouseEvent : MouseEvent, xPixelsPerCell : Int, yPixelsPerCell : Int) : Void {
    }

    public function mouseDragged(mouseEvent : MouseEvent, xPixelsPerCell : Int, yPixelsPerCell : Int) : Void {
    }

    public function mouseMoved(mouseEvent : MouseEvent, x : Int, y : Int) : Void {
        try {
            var mousePoint : GPoint = PointFactory.getInstance().createXY(mouseEvent.getPoint().x, mouseEvent.getPoint().y);
            var point : GPoint = PointFactory.getInstance().createXY(jre.lang.JavaNumber.divide(mousePoint.getX(), x), jre.lang.JavaNumber.divide(mousePoint.getY(), y));
            this.currentMousePoint = point;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e);
        }
    }

    public function keyPressed(keyEvent : KeyEvent) : Void {
        try {
            var keyCode : Int = keyEvent.getKeyCode();
            if (keyCode == keyEvent.VK_ESCAPE) {
                StatusFactory.getInstance().setStatus("Deactivated");
                this.deactivate();
            } else if (keyCode == keyEvent.VK_UP) {
                this.translate(0, -1);
            } else if (keyCode == keyEvent.VK_DOWN) {
                this.translate(0, 1);
            } else if (keyCode == keyEvent.VK_LEFT) {
                this.translate(-1, 0);
            } else if (keyCode == keyEvent.VK_RIGHT) {
                this.translate(1, 0);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, gameInputStrings.KEY_PRESSED, e);
        }
    }

    public function keyReleased(keyEvent : KeyEvent) : Void {
    }

    public function keyTyped(keyEvent : KeyEvent) : Void {
    }

}

