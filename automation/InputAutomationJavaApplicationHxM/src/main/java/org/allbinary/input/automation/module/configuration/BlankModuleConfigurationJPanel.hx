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
package org.allbinary.input.automation.module.configuration;

//import javax.swing.GroupLayout;
//import javax.swing.JLabel;
//import javax.swing.JPanel;

class BlankModuleConfigurationJPanel extends JPanel {
    public function new() {
        super();
        this.initComponents();
    }

    private function initComponents() : Void {
        this.jLabel1 = new JLabel();
        this.jLabel1.setText("No Configuration Available");
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, layout.createSequentialGroup().addContainerGap(231, Short.MAX_VALUE).addComponent(jLabel1).addGap(225, 225, 225)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(jLabel1).addContainerGap(362, Short.MAX_VALUE)));
    }

    private var jLabel1 : JLabel = null;
}

