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
//import java.awt.Graphics;
import jre.util.HashMap;
//import javax.swing.tree.MutableTreeNode;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom;
import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel;
import org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.math.RectangleCollisionPointUtil;
import org.allbinary.string.CommonStrings;
import org.w3c.dom.Node;
import jre.awt.event.KeyEvent;
//import java.awt.event.MouseEvent;

class SelectionTool implements GraphicItemInterface {
    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final canvasJPanel : CanvasJPanel;
    private var active : Bool = true;
    public function new(canvasJPanel : CanvasJPanel) {
        this.endPoint = this.startPoint;
        this.canvasJPanel = canvasJPanel;
    }

    public function setColor(color : Color) : Void {
    }

    public function getTreeNode() : MutableTreeNode {
        return null;
    }

    public function getPointsInterface() : Points {
        return null;
    }

    public function setPointsInterface(points : Points) : Void {
    }

    public function isValid() : Bool {
        return true;
    }

    public function isActive() : Bool {
        return this.active;
    }

    public function deactivate() : Void {
    }

    public function activate() : Void {
    }

    public function setFulcrumPoint(point : GPoint) : Void {
    }

    // throws Exception
    public function translate(x : Int, y : Int) : Void {
    }

    public function setRotate(theta : Float) : Void {
    }

    public function addRotate(theta : Float) : Void {
    }

    public function setAngle(angle : Float) : Void {
    }

    public function addAngle(angle : Float) : Void {
    }

    public function getAngle() : Float {
        return 0.0;
    }

    private var controlIdDown : Bool = false;
    private function makeSelection() : Void {
        var xRect : Int = this.getXRect();
        var xRect2 : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.abs(this.endPoint.getX() - this.startPoint.getX()) + xRect);
        var yRect : Int = this.getYRect();
        var yRect2 : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.abs(this.endPoint.getY() - this.startPoint.getY()) + yRect);
        var hashMap : HashMap<Dynamic, Dynamic> = this.canvasJPanel.getGraphicItemHashMap();
        final graphicItemArray : haxe.ds.Vector<Any> = hashMap.keySet().toArray();
        final size : Int = graphicItemArray.length;
        for (index in 0...size) {
            var item : GraphicItemInterface = (cast hashMap.get(graphicItemArray[index]) : GraphicItemInterface);
            if (item.getName() == LinesGraphicItem.getStaticName()) {
                if (RectangleCollisionPointUtil.allPointsInsideCell(xRect, yRect, xRect2, yRect2, item.getPointsInterface().getPoints(), this.canvasJPanel.getXPixelsPerWorkAreaPixel(), this.canvasJPanel.getYPixelsPerWorkAreaPixel())) {
                    item.setColor(Color.YELLOW);
                    item.activate();
                } else if (!this.controlIdDown) {
                    item.setColor(Color.WHITE);
                    item.deactivate();
                }
            }
        }
    }

    private final rectColor : Color = new Color(jre.lang.JavaObject.intValue(BasicColorFactory.getInstance().RED));
    public function getXRect() : Int {
        var xDiff : Int = this.endPoint.getX() - this.startPoint.getX();
        var xRect : Int = this.startPoint.getX();
        if (xDiff < 0) {
            xRect = this.endPoint.getX();
        }
        return xRect;
    }

    public function getYRect() : Int {
        var yDiff : Int = this.endPoint.getY() - this.startPoint.getY();
        var yRect : Int = this.startPoint.getY();
        if (yDiff < 0) {
            yRect = this.endPoint.getY();
        }
        return yRect;
    }

    public function paint(g : Graphics, canvasAngle : Null<Float>, dimension : IntegerDimension, x : Int, y : Int) : Void {
        g.setColor(this.rectColor);
        var xRect : Int = this.getXRect();
        var width : Int = jre.lang.JavaMath.abs(this.endPoint.getX() - this.startPoint.getX());
        var yRect : Int = this.getYRect();
        var height : Int = jre.lang.JavaMath.abs(this.endPoint.getY() - this.startPoint.getY());
        g.drawRect(xRect, yRect, width, height);
    }

    // throws Exception
    public function toDom(canvasDom : CanvasDom) : Node {
        return null;
    }

    public function removePoint() : GPoint {
        return null;
    }

    public function addPoint(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            this.addPoint_GPoint(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: addPoint");
    }

    public function addPoint_GPoint(point : GPoint) : Void {
    }

    private static final NAME : String = "Selection Tool";
    public function getName() : String {
        return SelectionTool.NAME;
    }

    public static function getStaticName() : String {
        return SelectionTool.NAME;
    }

    private var startPoint : GPoint = PointFactory.getInstance().ZERO_ZERO;
    private var endPoint : GPoint;
    public function mouseClicked(mouseEvent : MouseEvent, xPixelsPerCell : Int, yPixelsPerCell : Int) : Void {
    }

    public function mouseMoved(mouseEvent : MouseEvent, xPixelsPerCell : Int, yPixelsPerCell : Int) : Void {
    }

    public function mouseEntered(mouseEvent : MouseEvent) : Void {
    }

    public function mouseExited(mouseEvent : MouseEvent) : Void {
    }

    public function mousePressed(mouseEvent : MouseEvent, xPixelsPerCell : Int, yPixelsPerCell : Int) : Void {
        this.logUtil.putF(this.commonStrings.START, this, MouseStrings.getInstance().MOUSE_PRESSED);
        this.startPoint = PointFactory.getInstance().createXY(mouseEvent.getX(), mouseEvent.getY());
        this.endPoint = this.startPoint;
    }

    public function mouseReleased(mouseEvent : MouseEvent, xPixelsPerCell : Int, yPixelsPerCell : Int) : Void {
        this.logUtil.putF(this.commonStrings.START, this, MouseStrings.getInstance().MOUSE_RELEASED);
        this.endPoint = PointFactory.getInstance().createXY(mouseEvent.getX(), mouseEvent.getY());
        this.active = false;
        this.makeSelection();
    }

    public function mouseDragged(mouseEvent : MouseEvent, xPixelsPerCell : Int, yPixelsPerCell : Int) : Void {
        this.endPoint = PointFactory.getInstance().createXY(mouseEvent.getX(), mouseEvent.getY());
    }

    public function keyPressed(keyEvent : KeyEvent) : Void {
        if (keyEvent.getKeyCode() == keyEvent.VK_CONTROL) {
            this.controlIdDown = true;
        }
    }

    public function keyReleased(keyEvent : KeyEvent) : Void {
        if (keyEvent.getKeyCode() == keyEvent.VK_CONTROL) {
            this.controlIdDown = false;
        }
    }

    public function keyTyped(keyEvent : KeyEvent) : Void {
    }

    // throws Exception
    public function duplicate() : GraphicItemInterface {
        return null;
    }

}

