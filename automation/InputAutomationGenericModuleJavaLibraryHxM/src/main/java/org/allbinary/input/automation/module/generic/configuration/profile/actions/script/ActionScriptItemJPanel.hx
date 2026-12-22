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

import jre.awt.Dimension;
//import java.awt.GridLayout;
//import javax.swing.GroupLayout;
//import javax.swing.JPanel;
//import javax.swing.LayoutStyle;

class ActionScriptItemJPanel extends JPanel {
    public function new() {
        super();
        this.initComponents();
    }

    public function getNewActionScriptInputJPanel() : JPanel {
        return this.newActionScriptInputJPanel;
    }

    public function setNewActionScriptInputJPanel(newActionScriptInputJPanel : JPanel) : Void {
        this.newActionScriptInputJPanel = newActionScriptInputJPanel;
    }

    public function getRemoveJPanel() : JPanel {
        return this.removeJPanel;
    }

    public function setRemoveJPanel(removeJPanel : JPanel) : Void {
        this.removeJPanel = removeJPanel;
    }

    public function getScriptItemJPanel() : JPanel {
        return this.scriptItemJPanel;
    }

    public function setScriptItemJPanel(scriptItemJPanel : JPanel) : Void {
        this.scriptItemJPanel = scriptItemJPanel;
    }

    public function getNewActionScriptConditionJPanel() : JPanel {
        return this.newActionScriptConditionJPanel;
    }

    public function setNewActionScriptConditionJPanel(newActionScriptConditionJPanel : JPanel) : Void {
        this.newActionScriptConditionJPanel = newActionScriptConditionJPanel;
    }

    public function getChildActionScriptConditionJPanel() : JPanel {
        return this.childActionScriptConditionJPanel;
    }

    public function setChildActionScriptConditionJPanel(childActionScriptConditionJPanel : JPanel) : Void {
        this.childActionScriptConditionJPanel = childActionScriptConditionJPanel;
    }

    private function initComponents() : Void {
        this.newActionScriptInputJPanel = new JPanel();
        this.childActionScriptConditionJPanel = new JPanel();
        this.newActionScriptConditionJPanel = new JPanel();
        this.scriptItemJPanel = new JPanel();
        this.removeJPanel = new JPanel();
        this.newActionScriptInputJPanel.setLayout(new GridLayout(1, 0));
        var childActionScriptConditionJPanelLayout : GroupLayout = new GroupLayout(this.childActionScriptConditionJPanel);
        this.childActionScriptConditionJPanel.setLayout(childActionScriptConditionJPanelLayout);
        childActionScriptConditionJPanelLayout.setHorizontalGroup(childActionScriptConditionJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 229, Short.MAX_VALUE));
        childActionScriptConditionJPanelLayout.setVerticalGroup(childActionScriptConditionJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 8, Short.MAX_VALUE));
        this.newActionScriptConditionJPanel.setLayout(new GridLayout(1, 0));
        this.scriptItemJPanel.setLayout(new GridLayout(1, 1));
        this.removeJPanel.setLayout(new GridLayout(1, 1));
        this.removeJPanel.setMinimumSize(new Dimension(30, 20));
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(scriptItemJPanel, GroupLayout.PREFERRED_SIZE, 167, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(removeJPanel, GroupLayout.DEFAULT_SIZE, 56, Short.MAX_VALUE)).addComponent(newActionScriptInputJPanel, GroupLayout.DEFAULT_SIZE, 229, Short.MAX_VALUE).addComponent(newActionScriptConditionJPanel, GroupLayout.DEFAULT_SIZE, 229, Short.MAX_VALUE).addComponent(childActionScriptConditionJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(scriptItemJPanel, GroupLayout.DEFAULT_SIZE, 31, Short.MAX_VALUE).addComponent(removeJPanel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 31, Short.MAX_VALUE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(childActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(newActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, 28, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(newActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, 30, GroupLayout.PREFERRED_SIZE)));
    }

    private var childActionScriptConditionJPanel : JPanel = null;
    private var newActionScriptConditionJPanel : JPanel = null;
    private var newActionScriptInputJPanel : JPanel = null;
    private var removeJPanel : JPanel = null;
    private var scriptItemJPanel : JPanel = null;
}

