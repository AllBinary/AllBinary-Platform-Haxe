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
package org.allbinary.input.automation.module.generic.configuration.profile.actions.script;

//import java.awt.event.MouseEvent;
//import javax.swing.JPopupMenu;
//import javax.swing.JComponent;
//import javax.swing.tree.DefaultMutableTreeNode;
//import javax.swing.tree.DefaultTreeModel;
//import javax.swing.tree.TreePath;
import org.allbinary.input.automation.actions.script.JTreeInterface;
import org.allbinary.input.automation.actions.script.condition.CustomTreeNodeInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.GridLayout;
//import java.awt.event.MouseAdapter;
//import javax.swing.JPanel;
//import javax.swing.JScrollPane;
//import javax.swing.JTree;

@:allow(org.allbinary.input.automation.module.generic.configuration.profile.actions.script) class GenericProfileActionScriptJPanel extends JPanel implements JTreeInterface {
    public final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private var defaultMutableTreeNode : DefaultMutableTreeNode;
    private var genericProfileActionScript : GenericProfileActionScript = null;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.defaultMutableTreeNode = new DefaultMutableTreeNode("Root");
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
    }

    public function updateJTree() : Void {
        var defaultTreeModel : DefaultTreeModel = new DefaultTreeModel(this.getGenericProfileActionScript());
        this.getActionScriptJTree().setModel(defaultTreeModel);
        this.repaint();
        this.logUtil.putF("Updated UI", this, "updateJTree");
    }

    public function getGenericProfileActionScript() : GenericProfileActionScript {
        return this.genericProfileActionScript;
    }

    public function setGenericProfileActionScript(genericProfileActionScript : GenericProfileActionScript) : Void {
        this.genericProfileActionScript = genericProfileActionScript;
    }

    public function getActionScriptJTree() : JTree {
        return this.actionScriptJTree;
    }

    public function setActionScriptJTree(actionScriptJTree : JTree) : Void {
        this.actionScriptJTree = actionScriptJTree;
    }

    private function initComponents() : Void {
        this.jScrollPane1 = new JScrollPane();
        this.actionScriptJTree = new JTree();
        setLayout(new GridLayout(1, 0));
        this.actionScriptJTree.setPreferredSize(new Dimension(500, 500));
        this.actionScriptJTree.addMouseListener(new GPASJP_Anon_initComponents_1_1h4gu0g(this));
        this.jScrollPane1.setViewportView(this.actionScriptJTree);
        add(this.jScrollPane1);
    }

    private function actionScriptJTreeMouseReleased(evt : MouseEvent) : Void {
        var button : Int = evt.getButton();
        if (button == MouseEvent.BUTTON3) {
            var treePath : TreePath = this.getActionScriptJTree().getSelectionPath();
            if (treePath != null) {
                var anyType : Any = treePath.getLastPathComponent();
                if (Std.isOfType(anyType, CustomTreeNodeInterface)) {
                    var customTreeNodeInterface : CustomTreeNodeInterface = (cast anyType : CustomTreeNodeInterface);
                    var jPopupMenu : JPopupMenu = customTreeNodeInterface.getJPopupMenu();
                    jPopupMenu.show((cast evt.getSource() : JComponent), evt.getX(), evt.getY());
                }
            }
        }
    }

    private function actionScriptJTreeMouseClicked(evt : MouseEvent) : Void {
    }

    private var actionScriptJTree : JTree = null;
    private var jScrollPane1 : JScrollPane = null;
}

