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
package org.allbinary.graphics.j2me.workarea.canvas;

import jre.util.HashMap;
import org.allbinary.animation.vector.VectorCenterGenerator;
import org.allbinary.dom.DomHelper;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.GraphicsStrings;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel;
import org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory;
import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface;
import org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem;
import org.allbinary.logic.StdUtil;
import org.allbinary.util.BasicArrayList;
import org.w3c.dom.Node;
import org.w3c.dom.Document;

class CanvasDom {
    private var graphicsStrings : GraphicsStrings = GraphicsStrings.getInstance();
    public static final FRAME : String = "frame";
    public static final ROTATE : String = "rotate";
    public static final SIZE : String = "size";
    public static final X : String = "X";
    public static final Y : String = "Y";
    public static final ZOOM : String = "zoom";
    public static final GRID : String = "grid";
    public static final ENABLED : String = "enabled";
    public static final POSSIBLE : String = "possible";
    public static final GRAPHICITEMS : String = "graphicItems";
    public static final REAL_SIZE : String = "realSize";
    private var graphicItemHashMap : HashMap<Dynamic, Dynamic>;
    private var angle : Float;
    private var dimension : IntegerDimension;
    private var grid : Grid;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(CanvasDom);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Node" : (args[0] == null || Std.isOfType(args[0], Node)))) {
            final canvasNode : Node = args[0];
            this._newCanvasDom0(canvasNode);
        }
        else if (args.length == 1) {
            final canvasJPanel : CanvasJPanel = args[0];
            this._newCanvasDom1(canvasJPanel);
        }
    }

    private function _newCanvasDom0(canvasNode : Node) : Void {
        this.grid = new Grid();
        this.grid.grid = PointFactory.getInstance().createXY(0, 0);
        this.dimension = new IntegerDimension(0, 0);
        var name : String = canvasNode.getNodeName();
        if (Reflect.compare(name, CanvasDom.FRAME) == 0) {
            this.graphicItemHashMap = StdUtil.getInstance().createHashMap();
            var angleNode : Node = DomHelper.getInstance().searchNodeList(CanvasDom.ROTATE, canvasNode.getChildNodes());
            var angleTextNode : Node = angleNode.getFirstChild();
            var angle : Float = jre.lang.JavaObject.doubleValue(angleTextNode.getNodeValue());
            this.setAngle(angle);
            var sizeNode : Node = DomHelper.getInstance().searchNodeList(CanvasDom.SIZE, canvasNode.getChildNodes());
            var xNode : Node = DomHelper.getInstance().searchNodeList(CanvasDom.X, sizeNode.getChildNodes());
            var xTextNode : Node = xNode.getFirstChild();
            var x : Int = jre.lang.JavaObject.intValue(xTextNode.getNodeValue());
            var yNode : Node = DomHelper.getInstance().searchNodeList(CanvasDom.Y, sizeNode.getChildNodes());
            var yTextNode : Node = yNode.getFirstChild();
            var y : Int = jre.lang.JavaObject.intValue(yTextNode.getNodeValue());
            this.setWorkArea(x, y);
            var zoomNode : Node = DomHelper.getInstance().searchNodeList(CanvasDom.ZOOM, canvasNode.getChildNodes());
            var zoomTextNode : Node = zoomNode.getFirstChild();
            this.grid.setZoom(jre.lang.JavaObject.intValue(zoomTextNode.getNodeValue()));
            var gridNode : Node = DomHelper.getInstance().searchNodeList(CanvasDom.GRID, canvasNode.getChildNodes());
            var gridSizeNode : Node = DomHelper.getInstance().searchNodeList(CanvasDom.SIZE, gridNode.getChildNodes());
            var gridXNode : Node = DomHelper.getInstance().searchNodeList(CanvasDom.X, gridSizeNode.getChildNodes());
            var gridXTextNode : Node = gridXNode.getFirstChild();
            var gridX : Int = jre.lang.JavaObject.intValue(gridXTextNode.getNodeValue());
            var gridYNode : Node = DomHelper.getInstance().searchNodeList(CanvasDom.Y, gridSizeNode.getChildNodes());
            var gridYTextNode : Node = gridYNode.getFirstChild();
            var gridY : Int = jre.lang.JavaObject.intValue(gridYTextNode.getNodeValue());
            this.setGrid(gridX, gridY);
            var enableNode : Node = DomHelper.getInstance().searchNodeList(CanvasDom.ENABLED, gridNode.getChildNodes());
            var enableTextNode : Node = enableNode.getFirstChild();
            this.grid.showGrid(jre.lang.JavaObject.booleanValue(enableTextNode.getNodeValue()));
            var possibleNode : Node = DomHelper.getInstance().searchNodeList(CanvasDom.POSSIBLE, gridNode.getChildNodes());
            var possibleTextNode : Node = possibleNode.getFirstChild();
            this.grid.isGridPossibleField = jre.lang.JavaObject.booleanValue(possibleTextNode.getNodeValue());
            var graphicItemNodeList : BasicArrayList = DomHelper.getInstance().getChildrenWithoutTextNodes(CanvasDom.GRAPHICITEMS, canvasNode.getChildNodes());
            if (graphicItemNodeList != null) {
                this.graphicItemHashMap = GraphicItemFactory.getInstance().getInstanceFor(graphicItemNodeList);
            }
        } else {
            throw new jre.lang.JavaException("Frame Element Not Found but Found: " + name);
        }
    }

    private function _newCanvasDom1(canvasJPanel : CanvasJPanel) : Void {
        this.angle = canvasJPanel.getAngle();
        this.graphicItemHashMap = canvasJPanel.getGraphicItemHashMap();
        this.dimension = canvasJPanel.getCanvasDimension();
        this.grid = new Grid(canvasJPanel.getGrid());
        this.angle = canvasJPanel.getAngle();
    }

    public function getAngle() : Float {
        return this.angle;
    }

    public function getGraphicItemHashMap() : HashMap<Dynamic, Dynamic> {
        return this.graphicItemHashMap;
    }

    public function setAngle(angle : Float) : Void {
        this.angle = angle;
    }

    // throws Exception
    public function setWorkArea(x : Int, y : Int) : Void {
        this.setDimension(new IntegerDimension(x, y));
    }

    // throws Exception
    public function setGrid(gridX : Int, gridY : Int) : Void {
        this.grid.grid = PointFactory.getInstance().createXY(gridX, gridY);
    }

    private function getPointNode(point : GPoint, pointName : String) : Node {
        var document : Document = WorkAreaJPanel.getDocument();
        var pointNode : Node = (cast document.createElement(pointName) : Node);
        var xNode : Node = (cast document.createElement(CanvasDom.X) : Node);
        var xTextNode : Node = (cast document.createTextNode(Std.string(point.getX())) : Node);
        xNode.appendChild(xTextNode);
        var yNode : Node = (cast document.createElement(CanvasDom.Y) : Node);
        var yTextNode : Node = (cast document.createTextNode(Std.string(point.getY())) : Node);
        yNode.appendChild(yTextNode);
        pointNode.appendChild(xNode);
        pointNode.appendChild(yNode);
        return pointNode;
    }

    // throws Exception
    public function toDom() : Node {
        var document : Document = WorkAreaJPanel.getDocument();
        var frameNode : Node = (cast document.createElement(CanvasDom.FRAME) : Node);
        var angleNode : Node = (cast document.createElement(CanvasDom.ROTATE) : Node);
        var angleTextNode : Node = (cast document.createTextNode(Std.string(this.getAngle())) : Node);
        angleNode.appendChild(angleTextNode);
        var sizeNode : Node = (cast this.getPointNode(PointFactory.getInstance().createXY(this.getDimension().getWidth(), this.getDimension().getHeight()), CanvasDom.SIZE) : Node);
        var zoomNode : Node = (cast document.createElement(CanvasDom.ZOOM) : Node);
        var zoomTextNode : Node = (cast document.createTextNode(Std.string(this.getGrid().getZoom())) : Node);
        zoomNode.appendChild(zoomTextNode);
        var gridNode : Node = (cast document.createElement(CanvasDom.GRID) : Node);
        var gridSizeNode : Node = (cast this.getPointNode(this.getGrid().grid, CanvasDom.SIZE) : Node);
        gridNode.appendChild(gridSizeNode);
        var enableNode : Node = (cast document.createElement(CanvasDom.ENABLED) : Node);
        var enableTextNode : Node = (cast document.createTextNode(Std.string(this.getGrid().isGridOn())) : Node);
        enableNode.appendChild(enableTextNode);
        gridNode.appendChild(enableNode);
        var possibleNode : Node = (cast document.createElement(CanvasDom.POSSIBLE) : Node);
        var possibleTextNode : Node = (cast document.createTextNode(Std.string(this.getGrid().isGridPossible())) : Node);
        possibleNode.appendChild(possibleTextNode);
        gridNode.appendChild(possibleNode);
        var realSizeNode : Node = (cast document.createElement(REAL_SIZE) : Node);
        var vectorCenterGenerator : VectorCenterGenerator = new VectorCenterGenerator();
        vectorCenterGenerator.calculate(this.getGraphicItemHashMap());
        var widthNode : Node = (cast document.createElement(this.graphicsStrings.WIDTH) : Node);
        var widthTextNode : Node = (cast document.createTextNode(Std.string(vectorCenterGenerator.getWidth())) : Node);
        widthNode.appendChild(widthTextNode);
        realSizeNode.appendChild(widthNode);
        var heightNode : Node = (cast document.createElement(this.graphicsStrings.HEIGHT) : Node);
        var heightTextNode : Node = (cast document.createTextNode(Std.string(vectorCenterGenerator.getHeight())) : Node);
        heightNode.appendChild(heightTextNode);
        realSizeNode.appendChild(heightNode);
        frameNode.appendChild(angleNode);
        frameNode.appendChild(sizeNode);
        frameNode.appendChild(zoomNode);
        frameNode.appendChild(gridNode);
        frameNode.appendChild(realSizeNode);
        var graphicItemNode : Node = (cast document.createElement(CanvasDom.GRAPHICITEMS) : Node);
        final graphicItemArray : haxe.ds.Vector<Any> = this.getGraphicItemHashMap().keySet().toArray();
        final size : Int = graphicItemArray.length;
        for (index in 0...size) {
            var item : GraphicItemInterface = (cast this.graphicItemHashMap.get(graphicItemArray[index]) : GraphicItemInterface);
            if (item.getName() == LinesGraphicItem.getStaticName()) {
                if (item.isValid()) {
                    graphicItemNode.appendChild(item.toDom(this));
                }
            }
        }
        frameNode.appendChild(graphicItemNode);
        return frameNode;
    }

    public function getDimension() : IntegerDimension {
        return this.dimension;
    }

    public function setDimension(dimension : IntegerDimension) : Void {
        this.dimension = dimension;
    }

    public function getGrid() : Grid {
        return this.grid;
    }

}

