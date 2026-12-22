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

//import javax.swing.JTree;
//import javax.swing.tree.DefaultMutableTreeNode;
//import javax.swing.tree.MutableTreeNode;
//import javax.swing.tree.TreePath;
import org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource;
import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent;
import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService;
import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
//import java.awt.GridLayout;
//import java.awt.event.MouseAdapter;
//import java.awt.event.MouseEvent;
//import javax.swing.JMenuItem;
//import javax.swing.JPanel;
//import javax.swing.JPopupMenu;
//import javax.swing.JScrollPane;
//import javax.swing.event.PopupMenuEvent;
//import javax.swing.event.PopupMenuListener;

@:allow(org.allbinary.graphics.j2me.workarea) class WorkAreaJTreeJPanel extends JPanel {
    public final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private var rootTreeNode : DefaultMutableTreeNode;
    private var workAreaJTree : JTree = null;
    private var highlightedBasicArrayList : BasicArrayList;
    public function new(workAreaName : String) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.initComponents();
        this.rootTreeNode = new DefaultMutableTreeNode(workAreaName);
        this.workAreaPropertiesJPanel.removeAll();
        this.updateTree();
        this.highlightedBasicArrayList = new BasicArrayListD();
    }

    public function add(treeNode : MutableTreeNode) : Void {
        this.rootTreeNode.add(treeNode);
    }

    public function updateTree() : Void {
        this.workAreaJTree = new JTree(this.rootTreeNode);
        this.workAreaJTree.addMouseListener(new WorkAreaJTreeJPanel_Anon_updateTree_1(this));
        this.workAreaPropertiesJPanel.removeAll();
        this.workAreaPropertiesJPanel.add(this.workAreaJTree);
    }

    public function getNode(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || jre.lang.JavaObject.isArray(args[0]))) {
            return this.getNode_TreePathArray(args[0]);
        }
        if (args.length == 1) {
            return this.getNode_TreePath(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getNode");
    }

    public function getNode_TreePathArray(treePathArray : haxe.ds.Vector<TreePath>) : BasicArrayList {
        var basicArrayList : BasicArrayList = new BasicArrayListD();
        if (treePathArray != null) {
            for (index in 0...treePathArray.length) {
                basicArrayList.add(this.getNode(treePathArray[index]));
            }
        }
        return basicArrayList;
    }

    public function getNode_TreePath(treePath : TreePath) : DefaultMutableTreeNode {
        if (treePath != null) {
            var obj : haxe.ds.Vector<Any> = treePath.getPath();
            if (obj != null) {
                var node : DefaultMutableTreeNode = (cast obj[obj.length - 1] : DefaultMutableTreeNode);
                return node;
            }
        }
        return null;
    }

    // throws Exception
    public function deselectAll() : Void {
        var size : Int = this.highlightedBasicArrayList.size();
        this.logUtil.putF("size: " + size, this, "deselectAll");
        for (index in 0...size) {
            var node : DefaultMutableTreeNode = (cast this.highlightedBasicArrayList.get(index) : DefaultMutableTreeNode);
            MyGraphicItemEventService.fire(new MyGraphicItemEvent((cast new MyGraphicItemEventSource(MyGraphicItemEventService.DESELECT, node) : Any)));
        }
        this.highlightedBasicArrayList.clear();
    }

    // throws Exception
    public function selectGraphicItem(node : DefaultMutableTreeNode) : Void {
        this.highlightedBasicArrayList.add(node);
        MyGraphicItemEventService.fire(new MyGraphicItemEvent((cast new MyGraphicItemEventSource(MyGraphicItemEventService.SELECT, node) : Any)));
    }

    // throws Exception
    public function removeGraphicItem(node : DefaultMutableTreeNode) : Void {
        MyGraphicItemEventService.fire(new MyGraphicItemEvent((cast new MyGraphicItemEventSource(MyGraphicItemEventService.DELETE, node) : Any)));
    }

    // throws Exception
    public function removeCanvas(node : DefaultMutableTreeNode) : Void {
        MyCanvasEventService.fire(new MyCanvasEvent((cast new MyCanvasEventSource(MyCanvasEventService.DELETE, node) : Any)));
    }

    // throws Exception
    public function remove(treePath : TreePath) : Void {
        var node : DefaultMutableTreeNode = this.getNode(treePath);
        if (node != null) {
            if (Std.isOfType(node.getUserObject(), CanvasTreeLabel)) {
                this.removeCanvas(node);
            } else {
                this.removeGraphicItem(node);
            }
        }
        var parent : DefaultMutableTreeNode = (cast node.getParent() : DefaultMutableTreeNode);
        parent.remove(node);
    }

    private function copy(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            this.copy_();
            return null;
        }
        if (args.length == 1) {
            this.copy_TreePath(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: copy");
    }

    // throws Exception
    private function copy_() : Void {
        var treePath : TreePath = this.workAreaJTree.getSelectionPath();
        this.copy(treePath);
        this.updateTree();
        this.expand();
        this.repaint();
    }

    // throws Exception
    private function copy_TreePath(treePath : TreePath) : Void {
        var node : DefaultMutableTreeNode = this.getNode(treePath);
        if (node != null) {
            if (Std.isOfType(node.getUserObject(), CanvasTreeLabel)) {
                MyCanvasEventService.fire(new MyCanvasEvent((cast new MyCanvasEventSource(MyCanvasEventService.DUPLICATE, node) : Any)));
            } else {
                MyGraphicItemEventService.fire(new MyGraphicItemEvent((cast new MyGraphicItemEventSource(MyGraphicItemEventService.DUPLICATE, node) : Any)));
            }
        }
    }

    // throws Exception
    public function rotate(treePath : TreePath, angle : Float) : Void {
        var node : DefaultMutableTreeNode = this.getNode(treePath);
        if (node != null) {
            if (Std.isOfType(node.getUserObject(), CanvasTreeLabel)) {
                MyCanvasEventService.fire(new MyCanvasEvent((cast new MyCanvasEventSource(MyCanvasEventService.ROTATE, angle, node) : Any)));
            } else {
                MyGraphicItemEventService.fire(new MyGraphicItemEvent((cast new MyGraphicItemEventSource(MyGraphicItemEventService.ROTATE, angle, node) : Any)));
            }
        }
    }

    public function getRootTreeNode() : MutableTreeNode {
        return this.rootTreeNode;
    }

    public function expand(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            this.expand_();
            return null;
        }
        if (args.length == 1) {
            this.expand_TreePath(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: expand");
    }

    public function expand_() : Void {
        this.workAreaJTree.expandRow(0);
        this.workAreaJTree.expandRow(1);
    }

    public function expand_TreePath(treePath : TreePath) : Void {
        this.workAreaJTree.expandPath(treePath);
    }

    private function initComponents() : Void {
        itemJPopupMenu = new JPopupMenu();
        this.deleteJMenuItem = new JMenuItem();
        this.copyJMenuItem = new JMenuItem();
        this.rotateJMenuItem = new JMenuItem();
        this.itemJScrollPane1 = new JScrollPane();
        this.workAreaPropertiesJPanel = new JPanel();
        itemJPopupMenu.addPopupMenuListener(new WAJTJP_Anon_initComponents_1_0d5tmpm(this));
        this.deleteJMenuItem.setText("Delete");
        this.deleteJMenuItem.addMouseListener(new WAJTJP_Anon_initComponents_2_1elyfls(this));
        this.itemJPopupMenu.add(this.deleteJMenuItem);
        this.copyJMenuItem.setText("Copy");
        this.copyJMenuItem.addMouseListener(new WAJTJP_Anon_initComponents_3_1hnn7di(this));
        this.itemJPopupMenu.add(this.copyJMenuItem);
        this.rotateJMenuItem.setText("Rotate 45*");
        this.rotateJMenuItem.addMouseListener(new WAJTJP_Anon_initComponents_4_0qd50ad(this));
        this.itemJPopupMenu.add(this.rotateJMenuItem);
        setLayout(new GridLayout(1, 1));
        this.workAreaPropertiesJPanel.addMouseListener(new WAJTJP_Anon_initComponents_5_0b3n19f(this));
        this.workAreaPropertiesJPanel.setLayout(new GridLayout(1, 0));
        this.itemJScrollPane1.setViewportView(this.workAreaPropertiesJPanel);
        add(this.itemJScrollPane1);
    }

    private function rotateJMenuItemMousePressed(evt : MouseEvent) : Void {
        try {
            var treePath : TreePath = this.workAreaJTree.getSelectionPath();
            this.rotate(treePath, 45);
            this.updateTree();
            this.expand();
            this.repaint();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "rotateJMenuItemMousePressed", e);
        }
    }

    private function workAreaJTreeMousePressed(evt : MouseEvent) : Void {
        try {
            var selectedTreePathArray : haxe.ds.Vector<TreePath> = this.workAreaJTree.getSelectionPaths();
            var list : BasicArrayList = this.getNode(selectedTreePathArray);
            if (list.size() > 0) {
                if ((evt.getModifiers() & evt.BUTTON3_MASK) == evt.BUTTON3_MASK) {
                    for (index in 0...selectedTreePathArray.length) {
                        var defaultMutableTreeNode : DefaultMutableTreeNode = (cast list.get(index) : DefaultMutableTreeNode);
                        if (Std.isOfType(defaultMutableTreeNode.getUserObject(), CanvasTreeLabel)) {
                            this.itemJPopupMenu.show(this, evt.getX(), evt.getY());
                        } else {
                            this.itemJPopupMenu.show(this, evt.getX(), evt.getY());
                        }
                    }
                }
                if ((evt.getModifiers() & evt.BUTTON1_MASK) == evt.BUTTON1_MASK) {
                    this.deselectAll();
                    for (index in 0...selectedTreePathArray.length) {
                        var defaultMutableTreeNode : DefaultMutableTreeNode = (cast list.get(index) : DefaultMutableTreeNode);
                        if (Std.isOfType(defaultMutableTreeNode.getUserObject(), CanvasTreeLabel)) {
                            MyCanvasEventService.fire(new MyCanvasEvent((cast new MyCanvasEventSource(MyCanvasEventService.SELECT, defaultMutableTreeNode) : Any)));
                        } else {
                            this.selectGraphicItem(defaultMutableTreeNode);
                        }
                    }
                }
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "workAreaJTreeMousePressed", e);
        }
    }

    private function itemJPopupMenuPopupMenuWillBecomeInvisible(evt : PopupMenuEvent) : Void {
    }

    private function itemJPopupMenuPopupMenuWillBecomeVisible(evt : PopupMenuEvent) : Void {
    }

    private function copyJMenuItemMousePressed(evt : MouseEvent) : Void {
        try {
            this.copy();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "copyJMenuItemMousePressed", e);
        }
    }

    private function deleteJMenuItemMousePressed(evt : MouseEvent) : Void {
        try {
            var selectedTreePathArray : haxe.ds.Vector<TreePath> = this.workAreaJTree.getSelectionPaths();
            for (index in 0...selectedTreePathArray.length) {
                var treePath : TreePath = selectedTreePathArray[index];
                this.remove(treePath);
                this.updateTree();
                this.expand();
                this.repaint();
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "deleteJMenuItemMousePressed", e);
        }
    }

    private function workAreaPropertiesJPanelMousePressed(evt : MouseEvent) : Void {
    }

    private var copyJMenuItem : JMenuItem = null;
    private var deleteJMenuItem : JMenuItem = null;
    private var itemJPopupMenu : JPopupMenu = null;
    private var itemJScrollPane1 : JScrollPane = null;
    private var rotateJMenuItem : JMenuItem = null;
    private var workAreaPropertiesJPanel : JPanel = null;
}

