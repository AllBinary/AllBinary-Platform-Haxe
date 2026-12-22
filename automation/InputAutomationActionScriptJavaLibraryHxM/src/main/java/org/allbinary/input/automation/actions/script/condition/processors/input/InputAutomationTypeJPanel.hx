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
//import javax.swing.GroupLayout;
//import javax.swing.JComboBox;
//import javax.swing.JLabel;
//import javax.swing.JPanel;
//import javax.swing.LayoutStyle;

class InputAutomationTypeJPanel extends JPanel {
    public function new() {
        super();
        this.initComponents();
    }

    public function getInputAutomationTypeJComboBox() : JComboBox {
        return this.inputAutomationTypeJComboBox;
    }

    public function setInputAutomationTypeJComboBox(inputAutomationTypeJComboBox : JComboBox) : Void {
        this.inputAutomationTypeJComboBox = inputAutomationTypeJComboBox;
    }

    private function initComponents() : Void {
        this.inputAutomationTypeJComboBox = new JComboBox();
        this.jLabel1 = new JLabel();
        this.inputAutomationTypeJComboBox.setModel(new DefaultComboBoxModel(haxe.ds.Vector.fromArrayCopy((["DirectX", "DirectX 8", "Low Level", "Java Robot"] : Array<String>))));
        this.jLabel1.setText("Input Type:");
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(inputAutomationTypeJComboBox, 0, 98, Short.MAX_VALUE)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel1).addComponent(inputAutomationTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)));
    }

    private var inputAutomationTypeJComboBox : JComboBox = null;
    private var jLabel1 : JLabel = null;
}

