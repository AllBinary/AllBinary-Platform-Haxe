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
package org.allbinary.graphics.j2me.workarea;

import jre.awt.Component;
import jre.awt.Dimension;
//import java.awt.GridBagLayout;
import jre.util.EventListener;
import jre.util.HashMap;
import jre.util.LinkedList;
//import javax.swing.*;
//import javax.swing.tree.MutableTreeNode;
import org.allbinary.dom.DomHelper;
import org.allbinary.graphics.j2me.StatusFactory;
import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom;
import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventListener;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService;
import org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel;
import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel;
import org.allbinary.log.LOGGING;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
//import java.awt.GridBagConstraints;
//import java.awt.GridLayout;
//import java.awt.event.KeyAdapter;
import jre.awt.event.KeyEvent;
//import javax.swing.JPanel;

@:allow(org.allbinary.graphics.j2me.workarea) class WorkAreaJPanel extends JPanel implements WorkAreaJPanelInterface implements MyCanvasEventListener implements EventListener implements Runnable {
    public var logUtil : LogUtil;
    private var canvasJPanelList : LinkedList<Dynamic> = null;
    private var canvasHolderJPanel : JPanel = null;
    private var name : String = null;
    private var selectedFrame : Int = 0;
    private static var document : Document = null;
    private var propertiesJPanel : PropertiesJPanel = null;
    private var workAreaJTreeJPanel : WorkAreaJTreeJPanel = null;
    private var isPlayingField : Bool;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(WorkAreaJPanel);
        if (args.length == 4) {
            final name : String = args[0];
            final dimension : Dimension = args[1];
            final x : Int = args[2];
            final y : Int = args[3];
            super();
        this.logUtil = LogUtil.getInstance();
        this.isPlayingField = false;
            this._newWorkAreaJPanel0(name, dimension, x, y);
        }
        else if (args.length == 2) {
            final workAreaDom : WorkAreaDom = args[0];
            final dimension : Dimension = args[1];
            super();
        this.logUtil = LogUtil.getInstance();
        this.isPlayingField = false;
            this._newWorkAreaJPanel1(workAreaDom, dimension);
        }
    }

    private function _newWorkAreaJPanel0(name : String, dimension : Dimension, x : Int, y : Int) : Void {
        try {
            this.initComponents();
            this.name = name;
            this.initMyComponents(dimension);
            this.workAreaJTreeJPanel = new WorkAreaJTreeJPanel(this.name);
            var canvasJPanel : CanvasJPanel = new CanvasJPanel(this.workAreaJTreeJPanel, this.getSize(), x, y);
            this.canvasJPanelList.add(canvasJPanel);
            this.selectedFrame = 0;
            this.propertiesJPanel.set(this.workAreaJTreeJPanel);
            this.canvasHolderJPanel.add((cast canvasJPanel : Component));
        } catch (e : haxe.Exception) {
            throw e;
        }
    }

    private function _newWorkAreaJPanel1(workAreaDom : WorkAreaDom, dimension : Dimension) : Void {
        try {
            this.initComponents();
            this.name = workAreaDom.getName();
            this.initMyComponents(dimension);
            var canvasNodeList : BasicArrayList = workAreaDom.getCanvasNodes();
            var numberOfFrames : Int = canvasNodeList.size();
            for (index in 0...numberOfFrames) {
                var node : Node = (cast canvasNodeList.get(index) : Node);
                var canvasJPanel : CanvasJPanel = new CanvasJPanel(this.workAreaJTreeJPanel, this.getSize(), new CanvasDom(node));
                this.canvasJPanelList.add(canvasJPanel);
            }
            this.selectedFrame = 0;
            this.canvasHolderJPanel.add((cast this.getCurrentFrame() : Component));
            this.propertiesJPanel.set(this.workAreaJTreeJPanel);
        } catch (e : haxe.Exception) {
            if (LOGGING.contains(LOGGING.LOADINGERROR)) {
                this.logUtil.put("Constructor Error", this, "WorkAreaJPanel", e);
            }
            throw e;
        }
    }

    private function initMyComponents(dimension : Dimension) : Void {
        this.workAreaJTreeJPanel = new WorkAreaJTreeJPanel(this.name);
        this.canvasHolderJPanel = new JPanel();
        this.canvasHolderJPanel.setSize(dimension);
        this.canvasHolderJPanel.setLayout(new GridLayout(1, 1));
        this.setSize(dimension);
        this.canvasJPanelList = new LinkedList();
        var gridBagLayout : GridBagLayout = new GridBagLayout();
        var gridBagConstraints : GridBagConstraints = new GridBagConstraints();
        this.innerJPanel.setLayout(gridBagLayout);
        gridBagConstraints.gridx = 0;
        gridBagConstraints.gridy = 0;
        gridBagConstraints.gridwidth = 1;
        gridBagConstraints.fill = GridBagConstraints.BOTH;
        gridBagConstraints.weightx = .05;
        gridBagConstraints.weighty = .05;
        var toolJPanel : ToolJPanel = new ToolJPanel();
        gridBagLayout.setConstraints(toolJPanel, gridBagConstraints);
        this.innerJPanel.add(toolJPanel);
        gridBagConstraints = new GridBagConstraints();
        gridBagConstraints.gridx = 1;
        gridBagConstraints.gridy = 0;
        gridBagConstraints.gridwidth = 6;
        gridBagConstraints.fill = GridBagConstraints.BOTH;
        gridBagConstraints.weightx = 1;
        gridBagConstraints.weighty = 1;
        gridBagLayout.setConstraints(this.canvasHolderJPanel, gridBagConstraints);
        this.innerJPanel.add(this.canvasHolderJPanel);
        gridBagConstraints = new GridBagConstraints();
        gridBagConstraints.gridx = 8;
        gridBagConstraints.gridy = 0;
        gridBagConstraints.gridwidth = GridBagConstraints.REMAINDER;
        gridBagConstraints.fill = GridBagConstraints.BOTH;
        gridBagConstraints.weightx = .1;
        gridBagConstraints.weighty = .1;
        this.propertiesJPanel = new PropertiesJPanel();
        gridBagLayout.setConstraints(this.propertiesJPanel, gridBagConstraints);
        this.innerJPanel.add(this.propertiesJPanel);
        MyCanvasEventService.addListener((cast this : MyCanvasEventListener));
    }

    private function getCanvasHashMap() : HashMap<Dynamic, Dynamic> {
        final canvasJPanelHashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        final size : Int = this.canvasJPanelList.size();
        for (index in 0...size) {
            final canvasJPanel : CanvasJPanel = (cast this.canvasJPanelList.get(index) : CanvasJPanel);
            canvasJPanelHashMap.put(canvasJPanel.getTreeNode(), index);
        }
        return canvasJPanelHashMap;
    }

    // synchronized
    public function play() : Void {
        this.isPlayingField = true;
    }

    // synchronized
    public function stop() : Void {
        this.isPlayingField = false;
    }

    // synchronized
    public function isPlaying() : Bool {
        return this.isPlayingField;
    }

    public function getName() : String {
        return this.name;
    }

    public function setName(value : String) : Void {
        this.name = value;
    }

    public function disableCanvas() : Void {
        this.canvasHolderJPanel.removeAll();
    }

    public function enableCanvas() : Void {
        this.canvasHolderJPanel.add((cast this.getCurrentFrame() : Component));
    }

    public function deselect() : Void {
        super.setVisible(false);
    }

    public function select(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            this.select_();
            return null;
        }
        if (args.length == 1 && Std.isOfType(args[0], Int)) {
            this.select_int(args[0]);
            return null;
        }
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], MutableTreeNode))) {
            this.select_MutableTreeNode(args[0]);
            return null;
        }
        if (args.length == 1) {
            this.select_MyCanvasEvent(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: select");
    }

    public function select_() : Void {
        super.setVisible(true);
        if (this.canvasHolderJPanel.getComponentCount() == 1) {
            final component : Component = this.canvasHolderJPanel.getComponent(0);
            if (component != null) {
                component.repaint();
            }
        }
    }

    public function changeZoom(factor : Int) : Void {
        final size : Int = this.canvasJPanelList.size();
        for (index in 0...size) {
            var canvasJPanel : CanvasJPanel = (cast this.canvasJPanelList.get(index) : CanvasJPanel);
            canvasJPanel.getGrid().setZoom(canvasJPanel.getGrid().getZoom() + factor);
        }
    }

    public function getCurrentFrame() : CanvasJPanel {
        return (cast this.canvasJPanelList.get(this.selectedFrame) : CanvasJPanel);
    }

    private function initDuplicate(newCanvasJPanel : CanvasJPanel) : Void {
        if (newCanvasJPanel != null) {
            this.canvasJPanelList.add(newCanvasJPanel);
            this.select(this.canvasJPanelList.size() - 1);
        }
    }

    public function duplicate(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], MutableTreeNode))) {
            this.duplicate_MutableTreeNode(args[0]);
            return null;
        }
        if (args.length == 1) {
            this.duplicate_MyCanvasEvent(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: duplicate");
    }

    // throws Exception
    private function duplicate_MutableTreeNode(treeNode : MutableTreeNode) : Void {
        var canvasJPanelHashMap : HashMap<Dynamic, Dynamic> = this.getCanvasHashMap();
        if (canvasJPanelHashMap.containsKey(treeNode)) {
            var frameInteger : Null<Int> = (cast canvasJPanelHashMap.get(treeNode) : Null<Int>);
            var canvasJPanel : CanvasJPanel = (cast this.canvasJPanelList.get(jre.lang.JavaNumber.toInt(frameInteger)) : CanvasJPanel);
            this.initDuplicate(canvasJPanel.duplicate());
        }
    }

    // throws Exception
    public function autoRotate(increments : Int, totalAngle : Int) : Void {
        var incrementAngle : Int = (jre.lang.JavaMath.idiv(totalAngle, increments));
        for (index in 1...increments) {
            var canvasJPanel : CanvasJPanel = (cast this.getCurrentFrame() : CanvasJPanel);
            var newCanvasJPanel : CanvasJPanel = canvasJPanel.duplicate();
            newCanvasJPanel.setAngle(incrementAngle * index);
            this.initDuplicate(newCanvasJPanel);
        }
    }

    public function explodeAll() : Void {
        var canvasJPanel : CanvasJPanel = (cast this.getCurrentFrame() : CanvasJPanel);
        canvasJPanel.explodeAll();
    }

    public function autoExplode(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            this.autoExplode_int_int(args[0], args[1]);
            return null;
        }
        if (args.length == 1) {
            this.autoExplode_MyCanvasEvent(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: autoExplode");
    }

    // throws Exception
    public function autoExplode_int_int(numberOfFrames : Int, explodeType : Int) : Void {
        for (index in 1...numberOfFrames) {
            var canvasJPanel : CanvasJPanel = (cast this.getCurrentFrame() : CanvasJPanel);
            var newCanvasJPanel : CanvasJPanel = canvasJPanel.duplicate();
            newCanvasJPanel.explode(index + 1, explodeType);
            this.initDuplicate(newCanvasJPanel);
        }
    }

    // throws Exception
    public function autoMirror() : Void {
        var canvasJPanel : CanvasJPanel = (cast this.getCurrentFrame() : CanvasJPanel);
        var newCanvasJPanel : CanvasJPanel = canvasJPanel.duplicate();
        newCanvasJPanel.mirror();
        this.initDuplicate(newCanvasJPanel);
    }

    // synchronized
    private function select_int(index : Int) : Void {
        if (index < this.canvasJPanelList.size()) {
            var canvasJPanel : CanvasJPanel = (cast this.canvasJPanelList.get(index) : CanvasJPanel);
            if (canvasJPanel != null) {
                this.canvasHolderJPanel.removeAll();
                this.canvasHolderJPanel.add(canvasJPanel);
                this.selectedFrame = index;
                canvasJPanel.changed();
                this.canvasHolderJPanel.repaint();
                canvasJPanel.repaint();
            }
        }
    }

    private function select_MutableTreeNode(treeNode : MutableTreeNode) : Void {
        var canvasJPanelHashMap : HashMap<Dynamic, Dynamic> = this.getCanvasHashMap();
        var frameInteger : Null<Int> = (cast canvasJPanelHashMap.get(treeNode) : Null<Int>);
        if (frameInteger != null) {
            this.select(jre.lang.JavaNumber.toInt(frameInteger));
        }
    }

    public static function getDocument() : Document {
        return WorkAreaJPanel.document;
    }

    // throws Exception
    public function toDocument() : Document {
        WorkAreaJPanel.document = DomHelper.getInstance().createDocument();
        var workAreaNode : Node = WorkAreaJPanel.document.createElement(WorkAreaDom.WORKAREA);
        var nameNode : Node = WorkAreaJPanel.document.createElement(WorkAreaDom.NAME);
        var nameTextNode : Node = WorkAreaJPanel.document.createTextNode(this.name);
        nameNode.appendChild(nameTextNode);
        var framesNode : Node = WorkAreaJPanel.document.createElement(WorkAreaDom.FRAMES);
        final size : Int = this.canvasJPanelList.size();
        for (index in 0...size) {
            var canvasJPanel : CanvasJPanel = (cast this.canvasJPanelList.get(index) : CanvasJPanel);
            framesNode.appendChild(canvasJPanel.toDom());
        }
        workAreaNode.appendChild(nameNode);
        workAreaNode.appendChild(framesNode);
        WorkAreaJPanel.document.appendChild(workAreaNode);
        return document;
    }

    private function initComponents() : Void {
        this.innerJPanel = new JPanel();
        setLayout(new GridLayout(1, 1));
        this.innerJPanel.addKeyListener(new WorkAreaJPanel_Anon_initComponents_1(this));
        add(this.innerJPanel);
    }

    private function innerJPanelKeyReleased(evt : KeyEvent) : Void {
        StatusFactory.getInstance().setStatus("Key Pressed1");
    }

    private function innerJPanelKeyPressed(evt : KeyEvent) : Void {
        StatusFactory.getInstance().setStatus("Key Pressed2");
    }

    private function innerJPanelKeyTyped(evt : KeyEvent) : Void {
        StatusFactory.getInstance().setStatus("Key Pressed3");
    }

    public function keyPressed(keyEvent : KeyEvent) : Void {
        this.getCurrentFrame().keyPressed(keyEvent);
    }

    public function keyReleased(keyEvent : KeyEvent) : Void {
    }

    public function keyTyped(keyEvent : KeyEvent) : Void {
    }

    public function delete(evt : MyCanvasEvent) : Void {
        var canvasJPanelHashMap : HashMap<Dynamic, Dynamic> = this.getCanvasHashMap();
        if (canvasJPanelHashMap.containsKey(evt.getTreeNode())) {
            this.canvasHolderJPanel.removeAll();
            var frameInt : Null<Int> = (cast canvasJPanelHashMap.get(evt.getTreeNode()) : Null<Int>);
            this.canvasJPanelList.remove(jre.lang.JavaNumber.toInt(frameInt));
            this.select(jre.lang.JavaNumber.toInt(frameInt));
        }
    }

    // throws Exception
    public function duplicate_MyCanvasEvent(evt : MyCanvasEvent) : Void {
        this.duplicate(evt.getTreeNode());
    }

    public function select_MyCanvasEvent(evt : MyCanvasEvent) : Void {
        this.select(evt.getTreeNode());
        StatusFactory.getInstance().setStatus("Frame Selected");
    }

    public function rotate(evt : MyCanvasEvent) : Void {
        var canvasJPanelHashMap : HashMap<Dynamic, Dynamic> = this.getCanvasHashMap();
        var treeNode : MutableTreeNode = evt.getTreeNode();
        var frameInt : Null<Int> = (cast canvasJPanelHashMap.get(evt.getTreeNode()) : Null<Int>);
        var canvasJPanel : CanvasJPanel = (cast this.canvasJPanelList.get(jre.lang.JavaNumber.toInt(frameInt)) : CanvasJPanel);
        if (canvasJPanel != null) {
            canvasJPanel.addAngle(evt.getAngle());
            this.select(jre.lang.JavaNumber.toInt(frameInt));
        }
        StatusFactory.getInstance().setStatus("Canvas Rotated");
    }

    public function explode(evt : MyCanvasEvent) : Void {
        this.explodeAll();
    }

    // throws Exception
    public function autoExplode_MyCanvasEvent(evt : MyCanvasEvent) : Void {
        this.autoExplode(10, 0);
    }

    public function center(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            this.center_();
            return null;
        }
        if (args.length == 1) {
            this.center_MyCanvasEvent(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: center");
    }

    // throws Exception
    public function center_() : Void {
        var canvasJPanel : CanvasJPanel = (cast this.getCurrentFrame() : CanvasJPanel);
        canvasJPanel.center();
    }

    // throws Exception
    public function center_MyCanvasEvent(evt : MyCanvasEvent) : Void {
        this.center();
    }

    public function run() : Void {
        try {
            while (true) {
                if (this.isPlaying()) {
                    final size : Int = this.canvasJPanelList.size();
                    for (index in 0...size) {
                        if (!this.isPlaying()) {
                            break;
                        }
                        this.select(index);
                        Sys.sleep(haxe.Int64.toInt(100) / 1000);
                    }
                } else {
                    Sys.sleep(haxe.Int64.toInt(500) / 1000);
                }
                Sys.sleep(haxe.Int64.toInt(250) / 1000);
            }
        } catch (e : haxe.Exception) {
        }
    }

    private var innerJPanel : JPanel = null;
}

