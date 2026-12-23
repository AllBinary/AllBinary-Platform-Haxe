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
package org.allbinary.input.automation.module.actions.script.condition.processors.output;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
//import javax.swing.DefaultListModel;
import org.allbinary.input.media.image.InputImageType;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.Insets;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.AbstractListModel;
//import javax.swing.BorderFactory;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JCheckBox;
//import javax.swing.JDialog;
//import javax.swing.JLabel;
//import javax.swing.JList;
//import javax.swing.JPanel;
//import javax.swing.JScrollPane;
//import javax.swing.LayoutStyle;

@:allow(org.allbinary.input.automation.module.actions.script.condition.processors.output) class ImageActionScriptOutputJPanel extends JPanel {
    public final logUtil : LogUtil;
    public final commonStrings : CommonStrings;
    private var capturedImageActionScriptOutputInterface : ImageActionScriptOutputInterface;
    public function new(capturedImageActionScriptOutputInterface : ImageActionScriptOutputInterface) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.capturedImageActionScriptOutputInterface = capturedImageActionScriptOutputInterface;
        this.set();
    }

    private function set() : Void {
        this.setImageTypeJlistModel();
        var imageTypes : ImageTypes = this.capturedImageActionScriptOutputInterface.getImageTypes();
        var vector : BasicArrayList = imageTypes.getVector();
        var selectedArray : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...vector.size()) 0]);
        final size : Int = vector.size();
        for (index in 0...size) {
            var imageType : InputImageType = (cast vector.get(index) : InputImageType);
            { var jta_N66705 = selectedArray; var jti_N66705 : Int = index++; jta_N66705[jti_N66705] = imageType.getIndex(); };
        }
        this.itemTypesJList.setSelectedIndices(selectedArray);
        if (this.capturedImageActionScriptOutputInterface.isSaved()) {
            this.saveJCheckBox.setSelected(true);
        }
        if (this.capturedImageActionScriptOutputInterface.isSaved()) {
            this.displayJCheckBox.setSelected(true);
        }
        this.capturedImageActionScriptOutputInterface.log();
    }

    private function update() : Void {
        var anyType : haxe.ds.Vector<Any> = this.itemTypesJList.getSelectedValues();
        var imageTypes : ImageTypes = ImageTypes.valueOf(anyType);
        this.capturedImageActionScriptOutputInterface.setImageTypes(imageTypes);
        if (this.saveJCheckBox.isSelected()) {
            this.capturedImageActionScriptOutputInterface.setSaved(true);
        } else {
            this.capturedImageActionScriptOutputInterface.setSaved(false);
        }
        if (this.displayJCheckBox.isSelected()) {
            this.capturedImageActionScriptOutputInterface.setDisplay(true);
        } else {
            this.capturedImageActionScriptOutputInterface.setDisplay(false);
        }
        this.capturedImageActionScriptOutputInterface.log();
    }

    private function setImageTypeJlistModel() : Void {
        var defaultListModel : DefaultListModel = new DefaultListModel();
        var vector : BasicArrayList = InputImageType.getAllAsVector();
        final size : Int = vector.size();
        for (index in 0...size) {
            var imageType : InputImageType = (cast vector.get(index) : InputImageType);
            defaultListModel.addElement(imageType.getName());
        }
        this.itemTypesJList.setModel(defaultListModel);
    }

    public function getCapturedImageActionJDialog() : JDialog {
        return this.capturedImageActionJDialog;
    }

    public function setCapturedImageActionJDialog(capturedImageActionJDialog : JDialog) : Void {
        this.capturedImageActionJDialog = capturedImageActionJDialog;
    }

    private function initComponents() : Void {
        this.capturedImageActionJDialog = new JDialog();
        this.titleJLabel = new JLabel();
        this.okJButton = new JButton();
        this.saveJCheckBox = new JCheckBox();
        this.displayJCheckBox = new JCheckBox();
        this.jScrollPane1 = new JScrollPane();
        this.itemTypesJList = new JList();
        this.capturedImageActionJButton = new JButton();
        this.jLabel1 = new JLabel();
        this.capturedImageActionJDialog.setMinimumSize(new Dimension(250, 250));
        this.titleJLabel.setText("Image Output Options");
        this.okJButton.setText("OK");
        this.okJButton.addActionListener(new IASOJP_Anon_initComponents_1_1bgjkmj(this));
        this.saveJCheckBox.setText("Save To File");
        this.saveJCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.saveJCheckBox.setMargin(new Insets(0, 0, 0, 0));
        this.displayJCheckBox.setText("Display");
        this.displayJCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.displayJCheckBox.setMargin(new Insets(0, 0, 0, 0));
        this.displayJCheckBox.addActionListener(new IASOJP_Anon_initComponents_2_0dvn4pd(this));
        this.itemTypesJList.setModel(new IASOJP_Anon_initComponents_3_0j5bgnb());
        this.jScrollPane1.setViewportView(this.itemTypesJList);
        var capturedImageActionJDialogLayout : GroupLayout = new GroupLayout(this.capturedImageActionJDialog.getContentPane());
        this.capturedImageActionJDialog.getContentPane().setLayout(capturedImageActionJDialogLayout);
        capturedImageActionJDialogLayout.setHorizontalGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addGap(61, 61, 61).addComponent(titleJLabel)).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(displayJCheckBox).addComponent(saveJCheckBox, GroupLayout.Alignment.TRAILING)).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addGap(84, 84, 84).addComponent(okJButton)))).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(jScrollPane1, GroupLayout.DEFAULT_SIZE, 216, Short.MAX_VALUE))).addContainerGap()));
        capturedImageActionJDialogLayout.setVerticalGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addComponent(titleJLabel).addGap(5, 5, 5).addComponent(jScrollPane1, GroupLayout.DEFAULT_SIZE, 105, Short.MAX_VALUE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(saveJCheckBox).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(displayJCheckBox).addGap(9, 9, 9).addComponent(okJButton).addContainerGap()));
        setMinimumSize(new Dimension(100, 0));
        this.capturedImageActionJButton.setText("Edit");
        this.capturedImageActionJButton.addActionListener(new IASOJP_Anon_initComponents_4_1ovjo2s(this));
        this.jLabel1.setText("Capture Image:");
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(capturedImageActionJButton)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel1).addComponent(capturedImageActionJButton)));
    }

    private function displayJCheckBoxActionPerformed(evt : ActionEvent) : Void {
    }

    private function okJButtonActionPerformed(evt : ActionEvent) : Void {
        this.update();
        this.getCapturedImageActionJDialog().setVisible(false);
    }

    private function capturedImageActionJButtonActionPerformed(evt : ActionEvent) : Void {
        this.getCapturedImageActionJDialog().setVisible(true);
    }

    private var capturedImageActionJButton : JButton = null;
    private var capturedImageActionJDialog : JDialog = null;
    private var displayJCheckBox : JCheckBox = null;
    private var itemTypesJList : JList = null;
    private var jLabel1 : JLabel = null;
    private var jScrollPane1 : JScrollPane = null;
    private var okJButton : JButton = null;
    private var saveJCheckBox : JCheckBox = null;
    private var titleJLabel : JLabel = null;
}

