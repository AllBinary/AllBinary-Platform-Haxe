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
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.media.image.analysis.ColorRangeInterface;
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

@:allow(org.allbinary.input.automation.actions.script.condition) class ColorAtActionScriptConditionJPanel extends JPanel {
    public final logUtil : LogUtil;
    public final commonStrings : CommonStrings;
    private var colorAtActionScriptConditionInterface : ColorAtActionScriptConditionInterface;
    public function new(colorAtActionScriptConditionInterface : ColorAtActionScriptConditionInterface) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.colorAtActionScriptConditionInterface = colorAtActionScriptConditionInterface;
        this.set();
    }

    private function set() : Void {
        var colorRangeInterface : ColorRangeInterface = this.colorAtActionScriptConditionInterface.getColorRangeInterface();
        this.getMinRedJTextField().setText(Std.string(colorRangeInterface.getMinRed()));
        this.getMaxRedJTextField().setText(Std.string(colorRangeInterface.getMaxRed()));
        this.getMinGreenJTextField().setText(Std.string(colorRangeInterface.getMinGreen()));
        this.getMaxGreenJTextField().setText(Std.string(colorRangeInterface.getMaxGreen()));
        this.getMinBlueJTextField().setText(Std.string(colorRangeInterface.getMinBlue()));
        this.getMaxBlueJTextField().setText(Std.string(colorRangeInterface.getMaxBlue()));
        this.getColorAtXJTextField().setText(Std.string(this.colorAtActionScriptConditionInterface.getPoint().x));
        this.getColorAtYJTextField().setText(Std.string(this.colorAtActionScriptConditionInterface.getPoint().y));
        this.colorAtActionScriptConditionInterface.log();
    }

    private function update() : Void {
        var colorRangeInterface : ColorRangeInterface = this.colorAtActionScriptConditionInterface.getColorRangeInterface();
        colorRangeInterface.setMinRed(jre.lang.JavaObject.intValue(jre.lang.Integer.valueOf(this.getMinRedJTextField().getText())));
        colorRangeInterface.setMaxRed(jre.lang.JavaObject.intValue(jre.lang.Integer.valueOf(this.getMaxRedJTextField().getText())));
        colorRangeInterface.setMinGreen(jre.lang.JavaObject.intValue(jre.lang.Integer.valueOf(this.getMinGreenJTextField().getText())));
        colorRangeInterface.setMaxGreen(jre.lang.JavaObject.intValue(jre.lang.Integer.valueOf(this.getMaxGreenJTextField().getText())));
        colorRangeInterface.setMinBlue(jre.lang.JavaObject.intValue(jre.lang.Integer.valueOf(this.getMinBlueJTextField().getText())));
        colorRangeInterface.setMaxBlue(jre.lang.JavaObject.intValue(jre.lang.Integer.valueOf(this.getMaxBlueJTextField().getText())));
        var xString : String = this.getColorAtXJTextField().getText();
        if (!StringValidationUtil.getInstance().isEmpty(xString) && StringValidationUtil.getInstance().isNumber(xString)) {
            this.colorAtActionScriptConditionInterface.getPoint().x = jre.lang.Integer.parseInt(xString);
        }
        var yString : String = this.getColorAtYJTextField().getText();
        if (!StringValidationUtil.getInstance().isEmpty(yString) && StringValidationUtil.getInstance().isNumber(yString)) {
            this.colorAtActionScriptConditionInterface.getPoint().y = jre.lang.Integer.parseInt(xString);
        }
        this.colorAtActionScriptConditionInterface.log();
    }

    public function getColorAtXJTextField() : JTextField {
        return this.colorAtXJTextField;
    }

    public function setColorAtXJTextField(colorAtXJTextField : JTextField) : Void {
        this.colorAtXJTextField = colorAtXJTextField;
    }

    public function getColorAtYJTextField() : JTextField {
        return this.colorAtYJTextField;
    }

    public function setColorAtYJTextField(colorAtYJTextField : JTextField) : Void {
        this.colorAtYJTextField = colorAtYJTextField;
    }

    public function getMaxBlueJTextField() : JTextField {
        return this.maxBlueJTextField;
    }

    public function setMaxBlueJTextField(maxBlueJTextField : JTextField) : Void {
        this.maxBlueJTextField = maxBlueJTextField;
    }

    public function getMaxGreenJTextField() : JTextField {
        return this.maxGreenJTextField;
    }

    public function setMaxGreenJTextField(maxGreenJTextField : JTextField) : Void {
        this.maxGreenJTextField = maxGreenJTextField;
    }

    public function getMaxRedJTextField() : JTextField {
        return this.maxRedJTextField;
    }

    public function setMaxRedJTextField(maxRedJTextField : JTextField) : Void {
        this.maxRedJTextField = maxRedJTextField;
    }

    public function getMinBlueJTextField() : JTextField {
        return this.minBlueJTextField;
    }

    public function setMinBlueJTextField(minBlueJTextField : JTextField) : Void {
        this.minBlueJTextField = minBlueJTextField;
    }

    public function getMinGreenJTextField() : JTextField {
        return this.minGreenJTextField;
    }

    public function setMinGreenJTextField(minGreenJTextField : JTextField) : Void {
        this.minGreenJTextField = minGreenJTextField;
    }

    public function getMinRedJTextField() : JTextField {
        return this.minRedJTextField;
    }

    public function setMinRedJTextField(minRedJTextField : JTextField) : Void {
        this.minRedJTextField = minRedJTextField;
    }

    public function getYJLabel() : JLabel {
        return this.yJLabel;
    }

    public function setYJLabel(yJLabel : JLabel) : Void {
        this.yJLabel = yJLabel;
    }

    public function getColorAtActionJDialog() : JDialog {
        return this.colorAtActionJDialog;
    }

    public function setColorAtActionJDialog(colorAtActionJDialog : JDialog) : Void {
        this.colorAtActionJDialog = colorAtActionJDialog;
    }

    private function initComponents() : Void {
        this.colorAtActionJDialog = new JDialog();
        this.titleJLabel = new JLabel();
        this.locationJLabel = new JLabel();
        this.colorAtXJTextField = new JTextField();
        this.xJLabel = new JLabel();
        this.yJLabel = new JLabel();
        this.colorAtYJTextField = new JTextField();
        this.colorRangeJLabel = new JLabel();
        this.redJLabel = new JLabel();
        this.minJLabel = new JLabel();
        this.maxJLabel = new JLabel();
        this.greenJLabel = new JLabel();
        this.blueJLabel = new JLabel();
        this.minRedJTextField = new JTextField();
        this.maxRedJTextField = new JTextField();
        this.maxGreenJTextField = new JTextField();
        this.minBlueJTextField = new JTextField();
        this.maxBlueJTextField = new JTextField();
        this.okJButton = new JButton();
        this.minGreenJTextField = new JTextField();
        this.colorAtActionJButton = new JButton();
        this.jLabel1 = new JLabel();
        this.colorAtActionJDialog.setMinimumSize(new Dimension(350, 250));
        this.titleJLabel.setText("              Color At Action Options            ");
        this.locationJLabel.setText("Location:");
        this.xJLabel.setText("X:");
        this.yJLabel.setText("Y:");
        this.colorRangeJLabel.setText("Color Range");
        this.redJLabel.setText("Red:");
        this.minJLabel.setText("Minimum");
        this.maxJLabel.setText("Maximum");
        this.greenJLabel.setText("Green:");
        this.blueJLabel.setText("Blue:");
        this.okJButton.setText("OK");
        this.okJButton.addActionListener(new CAASCJP_Anon_initComponents_1_16salyt(this));
        var colorAtActionJDialogLayout : GroupLayout = new GroupLayout(this.colorAtActionJDialog.getContentPane());
        this.colorAtActionJDialog.getContentPane().setLayout(colorAtActionJDialogLayout);
        colorAtActionJDialogLayout.setHorizontalGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(okJButton).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(blueJLabel).addComponent(greenJLabel).addComponent(redJLabel).addComponent(colorRangeJLabel)).addGap(29, 29, 29)).addGroup(GroupLayout.Alignment.TRAILING, colorAtActionJDialogLayout.createSequentialGroup().addComponent(locationJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(xJLabel).addGap(18, 18, 18))).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(minBlueJTextField, GroupLayout.DEFAULT_SIZE, 40, Short.MAX_VALUE).addComponent(minGreenJTextField, GroupLayout.DEFAULT_SIZE, 40, Short.MAX_VALUE).addComponent(minJLabel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(minRedJTextField, GroupLayout.DEFAULT_SIZE, 40, Short.MAX_VALUE).addComponent(colorAtXJTextField, GroupLayout.DEFAULT_SIZE, 40, Short.MAX_VALUE)).addGap(16, 16, 16))).addGap(6, 6, 6).addComponent(yJLabel).addGap(24, 24, 24).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(maxJLabel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addGroup(GroupLayout.Alignment.LEADING, colorAtActionJDialogLayout.createSequentialGroup().addGap(1, 1, 1).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addComponent(maxBlueJTextField, GroupLayout.Alignment.TRAILING).addComponent(maxRedJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 43, Short.MAX_VALUE).addComponent(maxGreenJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.PREFERRED_SIZE, 43, GroupLayout.PREFERRED_SIZE))).addComponent(colorAtYJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 44, Short.MAX_VALUE)).addGap(22, 22, 22)).addGroup(GroupLayout.Alignment.TRAILING, colorAtActionJDialogLayout.createSequentialGroup().addComponent(titleJLabel).addGap(33, 33, 33)))));
        colorAtActionJDialogLayout.setVerticalGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(titleJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGap(15, 15, 15).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(xJLabel).addComponent(locationJLabel).addComponent(colorAtXJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(yJLabel)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(minJLabel).addComponent(colorRangeJLabel)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(minRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(redJLabel)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(greenJLabel).addComponent(minGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(blueJLabel).addComponent(minBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 17, Short.MAX_VALUE).addComponent(okJButton)).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGap(14, 14, 14).addComponent(colorAtYJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(maxJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(maxRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(maxGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(maxBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))).addContainerGap()));
        setPreferredSize(new Dimension(100, 0));
        this.colorAtActionJButton.setText("Edit");
        this.colorAtActionJButton.addActionListener(new CAASCJP_Anon_initComponents_2_00wctfz(this));
        this.jLabel1.setText("Color At:");
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 15, Short.MAX_VALUE).addComponent(colorAtActionJButton)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel1).addComponent(colorAtActionJButton)));
    }

    private function okJButtonActionPerformed(evt : ActionEvent) : Void {
        this.update();
        this.getColorAtActionJDialog().setVisible(false);
    }

    private function colorAtActionJButtonActionPerformed(evt : ActionEvent) : Void {
        this.getColorAtActionJDialog().setVisible(true);
    }

    private var blueJLabel : JLabel = null;
    private var colorAtActionJButton : JButton = null;
    private var colorAtActionJDialog : JDialog = null;
    private var colorAtXJTextField : JTextField = null;
    private var colorAtYJTextField : JTextField = null;
    private var colorRangeJLabel : JLabel = null;
    private var greenJLabel : JLabel = null;
    private var jLabel1 : JLabel = null;
    private var locationJLabel : JLabel = null;
    private var maxBlueJTextField : JTextField = null;
    private var maxGreenJTextField : JTextField = null;
    private var maxJLabel : JLabel = null;
    private var maxRedJTextField : JTextField = null;
    private var minBlueJTextField : JTextField = null;
    private var minGreenJTextField : JTextField = null;
    private var minJLabel : JLabel = null;
    private var minRedJTextField : JTextField = null;
    private var okJButton : JButton = null;
    private var redJLabel : JLabel = null;
    private var titleJLabel : JLabel = null;
    private var xJLabel : JLabel = null;
    private var yJLabel : JLabel = null;
}

