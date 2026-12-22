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

@:allow(org.allbinary.input.automation.module.generic.configuration.profile.actions.script) class GPASJP_Anon_initComponents_1_1h4gu0g extends MouseAdapter {
    public var jouter : GenericProfileActionScriptJPanel;
    public function new(jouter : GenericProfileActionScriptJPanel) {
        super();
        this.jouter = jouter;
    }

    public function mouseClicked(evt : MouseEvent) : Void {
        jouter.actionScriptJTreeMouseClicked(evt);
    }

    public function mouseReleased(evt : MouseEvent) : Void {
        jouter.actionScriptJTreeMouseReleased(evt);
    }

}

