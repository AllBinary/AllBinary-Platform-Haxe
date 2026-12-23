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
package org.allbinary.input.automation.actions.script.condition.processors.input;

//import javax.swing.DefaultComboBoxModel;
//import javax.swing.ComboBoxModel;
import org.allbinary.input.KeySingletonFactory;
import org.allbinary.input.automation.robot.InputRobot;
import org.allbinary.input.automation.robot.InputRobotFactory;
import org.allbinary.input.automation.robot.TempInputRobotNames;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.Insets;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.BorderFactory;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JComboBox;
//import javax.swing.JDialog;
//import javax.swing.JLabel;
//import javax.swing.JPanel;
//import javax.swing.JRadioButton;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;
//import javax.swing.SwingConstants;

@:allow(org.allbinary.input.automation.actions.script.condition.processors.input) class KeyboardActionScriptInputJPanel extends JPanel {
    public final logUtil : LogUtil;
    public final commonStrings : CommonStrings;
    private var keyActionScriptInputInterface : KeyboardActionScriptInputInterface;
    public function new(keyActionScriptInputInterface : KeyboardActionScriptInputInterface) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.keyActionScriptInputInterface = keyActionScriptInputInterface;
        var defaultComboBoxModel : DefaultComboBoxModel = new DefaultComboBoxModel();
        defaultComboBoxModel.addElement(TempInputRobotNames.DX_NAME);
        defaultComboBoxModel.addElement(InputRobot.NAME);
        this.inputAutomationTypeJComboBox.setModel(defaultComboBoxModel);
        this.keyNameJComboBox.setModel(KeyNameDefaultComboBoxModelFactory.getInstance());
        this.keyIntegerJComboBox.setModel(KeyCharDefaultComboBoxModelFactory.getInstance());
        if (this.keyActionScriptInputInterface.isNormal()) {
            this.normalJRadioButton.setSelected(true);
            this.pressJRadioButton.setSelected(false);
            this.releaseJRadioButton.setSelected(false);
        } else if (this.keyActionScriptInputInterface.isPress()) {
            this.normalJRadioButton.setSelected(false);
            this.pressJRadioButton.setSelected(true);
            this.releaseJRadioButton.setSelected(false);
        } else if (this.keyActionScriptInputInterface.isRelease()) {
            this.normalJRadioButton.setSelected(false);
            this.pressJRadioButton.setSelected(false);
            this.releaseJRadioButton.setSelected(true);
        }
        this.set();
    }

    private function set() : Void {
        var inputTypeComboBoxModel : ComboBoxModel = this.inputAutomationTypeJComboBox.getModel();
        inputTypeComboBoxModel.setSelectedItem(this.keyActionScriptInputInterface.getInputRobotInterface().getName());
        this.textJTextField.setText(this.keyActionScriptInputInterface.getText());
        this.delayJTextField.setText(Std.string(this.keyActionScriptInputInterface.getDelayBetweenKeys()));
        this.timeJTextField.setText(Std.string(this.keyActionScriptInputInterface.getTime()));
        this.keyActionScriptInputInterface.log();
    }

    // throws Exception
    private function updateInputType() : Void {
        var comboBoxModel : ComboBoxModel = this.inputAutomationTypeJComboBox.getModel();
        var selectedItem : String = (cast comboBoxModel.getSelectedItem() : String);
        if (!StringValidationUtil.getInstance().isEmpty(selectedItem)) {
            this.keyActionScriptInputInterface.setInputRobotInterface(InputRobotFactory.getInstance().get(selectedItem));
        }
    }

    private function getSelectedKey() : Null<Int> {
        var comboBoxModel : ComboBoxModel = this.keyNameJComboBox.getModel();
        var selectedItem : String = (cast comboBoxModel.getSelectedItem() : String);
        if (!StringValidationUtil.getInstance().isEmpty(selectedItem)) {
            return (cast KeySingletonFactory.getHashtable().get(selectedItem) : Null<Int>);
        }
        return null;
    }

    private function updateKeys() : Void {
        var text : String = this.textJTextField.getText();
        this.keyActionScriptInputInterface.setText(text);
    }

    // throws Exception
    private function update() : Void {
        this.updateInputType();
        this.updateKeys();
        this.keyActionScriptInputInterface.setTime(jre.lang.JavaObject.intValue(jre.lang.Integer.valueOf(this.timeJTextField.getText())));
        this.keyActionScriptInputInterface.log();
    }

    public function getKeyActionJDialog() : JDialog {
        return this.keyActionJDialog;
    }

    public function setKeyActionJDialog(keyActionJDialog : JDialog) : Void {
        this.keyActionJDialog = keyActionJDialog;
    }

    private function initComponents() : Void {
        this.keyActionJDialog = new JDialog();
        this.titleJLabel = new JLabel();
        this.addKeyJLabel = new JLabel();
        this.keyNameJComboBox = new JComboBox();
        this.timeJTextField = new JTextField();
        this.holdTimeJLabel = new JLabel();
        this.inputAutomationTypeJComboBox = new JComboBox();
        this.inputTypeJLabel = new JLabel();
        this.delayJTextField = new JTextField();
        this.delayBetweenJLabel = new JLabel();
        this.testJLabel = new JLabel();
        this.textJTextField = new JTextField();
        this.pressJRadioButton = new JRadioButton();
        this.releaseJRadioButton = new JRadioButton();
        this.normalJRadioButton = new JRadioButton();
        this.simultaneousJRadioButton = new JRadioButton();
        this.sequenceJRadioButton = new JRadioButton();
        this.jPanel1 = new JPanel();
        this.okJButton = new JButton();
        this.keyIntegerJComboBox = new JComboBox();
        this.keyActionJButton = new JButton();
        this.jLabel1 = new JLabel();
        this.keyActionJDialog.setMinimumSize(new Dimension(255, 280));
        this.titleJLabel.setHorizontalAlignment(SwingConstants.CENTER);
        this.titleJLabel.setText("Keyboard Input Options");
        this.addKeyJLabel.setText("Add Key:");
        this.keyNameJComboBox.addActionListener(new KASIJP_Anon_initComponents_1_0ajt6kc(this));
        this.timeJTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.holdTimeJLabel.setText("Hold Time (ms):");
        this.inputTypeJLabel.setText("Input Type:");
        this.delayJTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.delayBetweenJLabel.setText("Delay Between Keys (ms):");
        this.testJLabel.setText("Text:");
        this.textJTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.pressJRadioButton.setText("Press");
        this.pressJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.pressJRadioButton.setMargin(new Insets(0, 0, 0, 0));
        this.pressJRadioButton.addActionListener(new KASIJP_Anon_initComponents_2_1h0g4w6(this));
        this.releaseJRadioButton.setText("Release");
        this.releaseJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.releaseJRadioButton.setMargin(new Insets(0, 0, 0, 0));
        this.releaseJRadioButton.addActionListener(new KASIJP_Anon_initComponents_3_1ji2dsg(this));
        this.normalJRadioButton.setSelected(true);
        this.normalJRadioButton.setText("Normal");
        this.normalJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.normalJRadioButton.setMargin(new Insets(0, 0, 0, 0));
        this.normalJRadioButton.addActionListener(new KASIJP_Anon_initComponents_4_0nz9yib(this));
        this.simultaneousJRadioButton.setSelected(true);
        this.simultaneousJRadioButton.setText("Simultaneous");
        this.simultaneousJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.simultaneousJRadioButton.setMargin(new Insets(0, 0, 0, 0));
        this.simultaneousJRadioButton.addActionListener(new KASIJP_Anon_initComponents_5_099u5ph(this));
        this.sequenceJRadioButton.setText("Sequence");
        this.sequenceJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.sequenceJRadioButton.setMargin(new Insets(0, 0, 0, 0));
        this.sequenceJRadioButton.addActionListener(new KASIJP_Anon_initComponents_6_1f5rxsv(this));
        this.okJButton.setText("OK");
        this.okJButton.setHorizontalTextPosition(SwingConstants.CENTER);
        this.okJButton.addActionListener(new KASIJP_Anon_initComponents_7_1ljmjpl(this));
        this.jPanel1.add(this.okJButton);
        this.keyIntegerJComboBox.addActionListener(new KASIJP_Anon_initComponents_8_0qlghjs(this));
        var keyActionJDialogLayout : GroupLayout = new GroupLayout(this.keyActionJDialog.getContentPane());
        this.keyActionJDialog.getContentPane().setLayout(keyActionJDialogLayout);
        keyActionJDialogLayout.setHorizontalGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(keyActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(keyActionJDialogLayout.createSequentialGroup().addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addComponent(addKeyJLabel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(inputTypeJLabel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(inputAutomationTypeJComboBox, 0, 148, Short.MAX_VALUE).addComponent(textJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 148, Short.MAX_VALUE).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(keyNameJComboBox, 0, 101, Short.MAX_VALUE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(keyIntegerJComboBox, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE)))).addComponent(testJLabel, GroupLayout.PREFERRED_SIZE, 60, GroupLayout.PREFERRED_SIZE).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(normalJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(pressJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(releaseJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 48, GroupLayout.PREFERRED_SIZE)).addGroup(GroupLayout.Alignment.TRAILING, keyActionJDialogLayout.createSequentialGroup().addComponent(holdTimeJLabel).addGap(22, 22, 22).addComponent(timeJTextField, GroupLayout.DEFAULT_SIZE, 113, Short.MAX_VALUE)).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(delayBetweenJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 15, Short.MAX_VALUE).addComponent(delayJTextField, GroupLayout.PREFERRED_SIZE, 68, GroupLayout.PREFERRED_SIZE)).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(simultaneousJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(sequenceJRadioButton))).addContainerGap()).addComponent(titleJLabel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 229, Short.MAX_VALUE).addComponent(jPanel1, GroupLayout.DEFAULT_SIZE, 229, Short.MAX_VALUE));
        keyActionJDialogLayout.setVerticalGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(titleJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(inputTypeJLabel).addComponent(inputAutomationTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(addKeyJLabel).addComponent(keyIntegerJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(keyNameJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(testJLabel).addComponent(textJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(pressJRadioButton).addComponent(normalJRadioButton).addComponent(releaseJRadioButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(holdTimeJLabel).addComponent(timeJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(delayBetweenJLabel).addComponent(delayJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(simultaneousJRadioButton).addComponent(sequenceJRadioButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jPanel1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addContainerGap()));
        setMinimumSize(new Dimension(100, 0));
        this.keyActionJButton.setText("Edit");
        this.keyActionJButton.addActionListener(new KASIJP_Anon_initComponents_9_0bc749a(this));
        this.jLabel1.setText("Key:");
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 49, Short.MAX_VALUE).addComponent(keyActionJButton)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel1).addComponent(keyActionJButton)));
    }

    private function prependText(integer : Null<Int>) : Void {
        if (integer != null) {
            var newKey : String = "&#" + Std.string(integer) + ";";
            this.textJTextField.setText(newKey + this.textJTextField.getText());
        }
    }

    private function keyIntegerJComboBoxActionPerformed(evt : ActionEvent) : Void {
        this.keyIntegerJComboBox.getSelectedIndex();
        this.keyNameJComboBox.setSelectedIndex(this.keyIntegerJComboBox.getSelectedIndex());
    }

    private function sequenceJRadioButtonActionPerformed(evt : ActionEvent) : Void {
        if (this.sequenceJRadioButton.isSelected()) {
            this.delayJTextField.setText(CommonPhoneStrings.getInstance().ONE);
            this.simultaneousJRadioButton.setSelected(false);
        }
    }

    private function simultaneousJRadioButtonActionPerformed(evt : ActionEvent) : Void {
        if (this.simultaneousJRadioButton.isSelected()) {
            this.delayJTextField.setText(CommonPhoneStrings.getInstance().ZERO);
            this.sequenceJRadioButton.setSelected(false);
        }
    }

    private function keyNameJComboBoxActionPerformed(evt : ActionEvent) : Void {
        var integer : Null<Int> = this.getSelectedKey();
        this.prependText(integer);
        this.keyIntegerJComboBox.setSelectedIndex(this.keyNameJComboBox.getSelectedIndex());
    }

    private function okJButtonActionPerformed(evt : ActionEvent) : Void {
        try {
            this.update();
            this.getKeyActionJDialog().setVisible(false);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "okButtonActionPerformed", e);
        }
    }

    private function keyActionJButtonActionPerformed(evt : ActionEvent) : Void {
        this.getKeyActionJDialog().setVisible(true);
    }

    private function normalJRadioButtonActionPerformed(evt : ActionEvent) : Void {
        if (this.normalJRadioButton.isSelected()) {
            this.keyActionScriptInputInterface.setNormal();
            this.pressJRadioButton.setSelected(false);
            this.releaseJRadioButton.setSelected(false);
        }
    }

    private function releaseJRadioButtonActionPerformed(evt : ActionEvent) : Void {
        if (this.releaseJRadioButton.isSelected()) {
            this.keyActionScriptInputInterface.setRelease(true);
            this.keyActionScriptInputInterface.setPress(false);
            this.pressJRadioButton.setSelected(false);
            this.normalJRadioButton.setSelected(false);
        }
    }

    private function pressJRadioButtonActionPerformed(evt : ActionEvent) : Void {
        if (this.pressJRadioButton.isSelected()) {
            this.keyActionScriptInputInterface.setPress(true);
            this.keyActionScriptInputInterface.setRelease(false);
            this.releaseJRadioButton.setSelected(false);
            this.normalJRadioButton.setSelected(false);
        }
    }

    private var addKeyJLabel : JLabel = null;
    private var delayBetweenJLabel : JLabel = null;
    private var delayJTextField : JTextField = null;
    private var holdTimeJLabel : JLabel = null;
    private var inputAutomationTypeJComboBox : JComboBox = null;
    private var inputTypeJLabel : JLabel = null;
    private var jLabel1 : JLabel = null;
    private var jPanel1 : JPanel = null;
    private var keyActionJButton : JButton = null;
    private var keyActionJDialog : JDialog = null;
    private var keyIntegerJComboBox : JComboBox = null;
    private var keyNameJComboBox : JComboBox = null;
    private var normalJRadioButton : JRadioButton = null;
    private var okJButton : JButton = null;
    private var pressJRadioButton : JRadioButton = null;
    private var releaseJRadioButton : JRadioButton = null;
    private var sequenceJRadioButton : JRadioButton = null;
    private var simultaneousJRadioButton : JRadioButton = null;
    private var testJLabel : JLabel = null;
    private var textJTextField : JTextField = null;
    private var timeJTextField : JTextField = null;
    private var titleJLabel : JLabel = null;
}

