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
package org.allbinary.graphics.j2me.workarea.properties;

//import javax.swing.*;
//import java.awt.Font;
//import java.awt.GridLayout;
//import javax.swing.JButton;
//import javax.swing.JPanel;
//import javax.swing.JTextField;

class PropertiesJPanel extends JPanel {
    public function new() {
        super();
        this.initComponents();
    }

    public function set(panel : JPanel) : Void {
        this.workAreaPropertiesJPanel.add(panel);
        this.repaint();
    }

    private function initComponents() : Void {
        this.workAreaPropertiesJPanel = new JPanel();
        this.modifierJPanel = new JPanel();
        this.copyVerticalJButton = new JButton();
        this.copyHorizontalJButton = new JButton();
        this.rotateJPanel = new JPanel();
        this.rotateJButton = new JButton();
        this.angleJTextField = new JTextField();
        this.jPanel7 = new JPanel();
        this.upJButton = new JButton();
        this.downJButton = new JButton();
        this.jPanel8 = new JPanel();
        this.leftJButton = new JButton();
        this.rightJButton = new JButton();
        setLayout(new GridLayout(2, 1));
        this.workAreaPropertiesJPanel.setLayout(new GridLayout());
        add(this.workAreaPropertiesJPanel);
        this.modifierJPanel.setLayout(new GridLayout(6, 0));
        this.copyVerticalJButton.setFont(new Font("Dialog", 0, 10));
        this.copyVerticalJButton.setText("Copy Vertical");
        this.modifierJPanel.add(this.copyVerticalJButton);
        this.copyHorizontalJButton.setFont(new Font("Dialog", 0, 10));
        this.copyHorizontalJButton.setText("Copy Horizontal");
        this.modifierJPanel.add(this.copyHorizontalJButton);
        this.rotateJPanel.setLayout(new GridLayout(1, 2));
        this.rotateJButton.setFont(new Font("Dialog", 0, 10));
        this.rotateJButton.setText("Rotate");
        this.rotateJPanel.add(this.rotateJButton);
        this.angleJTextField.setText("Angle");
        this.rotateJPanel.add(this.angleJTextField);
        this.modifierJPanel.add(this.rotateJPanel);
        this.jPanel7.setLayout(new GridLayout(1, 2));
        this.upJButton.setFont(new Font("Dialog", 0, 10));
        this.upJButton.setText("Up");
        this.jPanel7.add(this.upJButton);
        this.downJButton.setFont(new Font("Dialog", 0, 10));
        this.downJButton.setText("Down");
        this.jPanel7.add(this.downJButton);
        this.modifierJPanel.add(this.jPanel7);
        this.jPanel8.setLayout(new GridLayout(1, 2));
        this.leftJButton.setFont(new Font("Dialog", 0, 10));
        this.leftJButton.setText("Left");
        this.jPanel8.add(this.leftJButton);
        this.rightJButton.setFont(new Font("Dialog", 0, 10));
        this.rightJButton.setText("Right");
        this.jPanel8.add(this.rightJButton);
        this.modifierJPanel.add(this.jPanel8);
        add(this.modifierJPanel);
    }

    private var rotateJButton : JButton = null;
    private var copyVerticalJButton : JButton = null;
    private var leftJButton : JButton = null;
    private var rotateJPanel : JPanel = null;
    private var angleJTextField : JTextField = null;
    private var workAreaPropertiesJPanel : JPanel = null;
    private var modifierJPanel : JPanel = null;
    private var upJButton : JButton = null;
    private var jPanel8 : JPanel = null;
    private var downJButton : JButton = null;
    private var jPanel7 : JPanel = null;
    private var rightJButton : JButton = null;
    private var copyHorizontalJButton : JButton = null;
}

