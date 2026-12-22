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

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.DefaultComboBoxModel;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JComboBox;
//import javax.swing.JDialog;
//import javax.swing.JLabel;
//import javax.swing.JPanel;
//import javax.swing.LayoutStyle;

@:allow(org.allbinary.input.automation.actions.script.condition) class AlwaysActionScriptConditionJPanel extends JPanel {
    public final logUtil : LogUtil;
    public final commonStrings : CommonStrings;
    private var alwaysActionScriptConditionInterface : AlwaysActionScriptConditionInterface;
    public function new(alwaysActionScriptConditionInterface : AlwaysActionScriptConditionInterface) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.alwaysActionScriptConditionInterface = alwaysActionScriptConditionInterface;
        this.set();
    }

    private function set() : Void {
        if (this.alwaysActionScriptConditionInterface.isIsOn()) {
            this.alwaysJComboBox.setSelectedIndex(0);
        } else {
            this.alwaysJComboBox.setSelectedIndex(1);
        }
        this.alwaysActionScriptConditionInterface.log();
    }

    private function update() : Void {
        if (this.alwaysJComboBox.getSelectedIndex() == 0) {
            this.alwaysActionScriptConditionInterface.setIsOn(true);
        } else {
            this.alwaysActionScriptConditionInterface.setIsOn(false);
        }
        this.alwaysActionScriptConditionInterface.log();
    }

    public function getAlwaysActionJDialog() : JDialog {
        return this.alwaysActionJDialog;
    }

    public function setAlwaysActionJDialog(alwaysActionJDialog : JDialog) : Void {
        this.alwaysActionJDialog = alwaysActionJDialog;
    }

    private function initComponents() : Void {
        this.alwaysActionJDialog = new JDialog();
        this.titleJLabel = new JLabel();
        this.okJButton = new JButton();
        this.jLabel2 = new JLabel();
        this.alwaysJComboBox = new JComboBox();
        this.alwaysActionJButton = new JButton();
        this.jLabel1 = new JLabel();
        this.alwaysActionJDialog.setMinimumSize(new Dimension(250, 150));
        this.titleJLabel.setText("Always Condition Options");
        this.okJButton.setText("OK");
        this.okJButton.addActionListener(new AASCJP_Anon_initComponents_1_0kfh2gu(this));
        this.jLabel2.setText("On:");
        this.alwaysJComboBox.setModel(new DefaultComboBoxModel(haxe.ds.Vector.fromArrayCopy((["true", "false"] : Array<String>))));
        var alwaysActionJDialogLayout : GroupLayout = new GroupLayout(this.alwaysActionJDialog.getContentPane());
        this.alwaysActionJDialog.getContentPane().setLayout(alwaysActionJDialogLayout);
        alwaysActionJDialogLayout.setHorizontalGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addGap(47, 47, 47).addGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addGroup(GroupLayout.Alignment.TRAILING, alwaysActionJDialogLayout.createSequentialGroup().addComponent(jLabel2).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(alwaysJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addComponent(titleJLabel))).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addGap(79, 79, 79).addComponent(okJButton))).addContainerGap(45, Short.MAX_VALUE)));
        alwaysActionJDialogLayout.setVerticalGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(titleJLabel).addGap(20, 20, 20).addGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(alwaysJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(jLabel2)).addGap(15, 15, 15).addComponent(okJButton).addContainerGap()));
        setMinimumSize(new Dimension(100, 0));
        this.alwaysActionJButton.setText("Edit");
        this.alwaysActionJButton.addActionListener(new AASCJP_Anon_initComponents_2_1lw7tac(this));
        this.jLabel1.setText("Always:");
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 33, Short.MAX_VALUE).addComponent(alwaysActionJButton)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel1).addComponent(alwaysActionJButton)));
    }

    private function okJButtonActionPerformed(evt : ActionEvent) : Void {
        this.update();
        this.getAlwaysActionJDialog().setVisible(false);
    }

    private function alwaysActionJButtonActionPerformed(evt : ActionEvent) : Void {
        this.getAlwaysActionJDialog().setVisible(true);
    }

    private var alwaysActionJButton : JButton = null;
    private var alwaysActionJDialog : JDialog = null;
    private var alwaysJComboBox : JComboBox = null;
    private var jLabel1 : JLabel = null;
    private var jLabel2 : JLabel = null;
    private var okJButton : JButton = null;
    private var titleJLabel : JLabel = null;
}

