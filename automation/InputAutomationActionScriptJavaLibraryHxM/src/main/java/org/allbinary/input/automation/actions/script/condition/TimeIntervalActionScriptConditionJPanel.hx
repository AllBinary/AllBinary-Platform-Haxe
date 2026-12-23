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
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JDialog;
//import javax.swing.JLabel;
//import javax.swing.JPanel;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;

@:allow(org.allbinary.input.automation.actions.script.condition) class TimeIntervalActionScriptConditionJPanel extends JPanel {
    public final logUtil : LogUtil;
    public final commonStrings : CommonStrings;
    private var timeIntervalActionScriptConditionInterface : TimeIntervalActionScriptConditionInterface;
    public function new(timeIntervalActionScriptConditionInterface : TimeIntervalActionScriptConditionInterface) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.timeIntervalActionScriptConditionInterface = timeIntervalActionScriptConditionInterface;
        this.set();
    }

    private function set() : Void {
        this.getTimeIntervalJTextField().setText(Std.string(this.timeIntervalActionScriptConditionInterface.getTimeDelayHelper().delay));
        this.timeIntervalActionScriptConditionInterface.log();
    }

    private function update() : Void {
        this.timeIntervalActionScriptConditionInterface.getTimeDelayHelper().delay = jre.lang.Integer.valueOf(this.getTimeIntervalJTextField().getText());
        this.timeIntervalActionScriptConditionInterface.log();
    }

    public function getTimeIntervalJTextField() : JTextField {
        return this.timeIntervalJTextField;
    }

    public function setTimeIntervalJTextField(timeIntervalJTextField : JTextField) : Void {
        this.timeIntervalJTextField = timeIntervalJTextField;
    }

    public function getTimeIntervalActionJDialog() : JDialog {
        return this.timeIntervalActionJDialog;
    }

    public function setTimeIntervalActionJDialog(timeIntervalActionJDialog : JDialog) : Void {
        this.timeIntervalActionJDialog = timeIntervalActionJDialog;
    }

    private function initComponents() : Void {
        this.timeIntervalActionJDialog = new JDialog();
        this.titleJLabel = new JLabel();
        this.okJButton = new JButton();
        this.jLabel2 = new JLabel();
        this.timeIntervalJTextField = new JTextField();
        this.timeIntervalActionJButton = new JButton();
        this.jLabel1 = new JLabel();
        this.timeIntervalActionJDialog.setMinimumSize(new Dimension(250, 150));
        this.titleJLabel.setText("Time Interval Condition Options");
        this.okJButton.setText("OK");
        this.okJButton.addActionListener(new TIASCJP_Anon_initComponents_1_15ngfwd(this));
        this.jLabel2.setText("Time (ms):");
        var timeIntervalActionJDialogLayout : GroupLayout = new GroupLayout(this.timeIntervalActionJDialog.getContentPane());
        this.timeIntervalActionJDialog.getContentPane().setLayout(timeIntervalActionJDialogLayout);
        timeIntervalActionJDialogLayout.setHorizontalGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(timeIntervalActionJDialogLayout.createSequentialGroup().addGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.TRAILING).addGroup(GroupLayout.Alignment.LEADING, timeIntervalActionJDialogLayout.createSequentialGroup().addGap(82, 82, 82).addComponent(okJButton)).addGroup(GroupLayout.Alignment.LEADING, timeIntervalActionJDialogLayout.createSequentialGroup().addGap(32, 32, 32).addGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(timeIntervalActionJDialogLayout.createSequentialGroup().addComponent(jLabel2).addGap(16, 16, 16).addComponent(timeIntervalJTextField, GroupLayout.DEFAULT_SIZE, 85, Short.MAX_VALUE)).addComponent(titleJLabel)))).addContainerGap(36, Short.MAX_VALUE)));
        timeIntervalActionJDialogLayout.setVerticalGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(timeIntervalActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(titleJLabel).addGap(20, 20, 20).addGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel2).addComponent(timeIntervalJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addGap(15, 15, 15).addComponent(okJButton).addContainerGap()));
        setMinimumSize(new Dimension(100, 0));
        this.timeIntervalActionJButton.setText("Edit");
        this.timeIntervalActionJButton.addActionListener(new TIASCJP_Anon_initComponents_2_046mchz(this));
        this.jLabel1.setText("Time Interval:");
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(timeIntervalActionJButton)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel1).addComponent(timeIntervalActionJButton)));
    }

    private function okJButtonActionPerformed(evt : ActionEvent) : Void {
        this.update();
        this.getTimeIntervalActionJDialog().setVisible(false);
    }

    private function timeIntervalActionJButtonActionPerformed(evt : ActionEvent) : Void {
        this.getTimeIntervalActionJDialog().setVisible(true);
    }

    private var jLabel1 : JLabel = null;
    private var jLabel2 : JLabel = null;
    private var okJButton : JButton = null;
    private var timeIntervalActionJButton : JButton = null;
    private var timeIntervalActionJDialog : JDialog = null;
    private var timeIntervalJTextField : JTextField = null;
    private var titleJLabel : JLabel = null;
}

