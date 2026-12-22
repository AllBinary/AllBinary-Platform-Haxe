/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
package org.allbinary.image.gui;

//import java.awt.image.BufferedImage;
//import java.awt.image.Raster;
import jre.io.File;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileWrapperUtil;
import org.allbinary.media.image.ImagePersistanceUtil;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageProcessorInputCompositeInterface;
import org.allbinary.media.image.ImageUtil;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.DefaultComboBoxModel;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JComboBox;
//import javax.swing.JLabel;
//import javax.swing.JPanel;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;

@:allow(org.allbinary.image.gui) class ResizeImageJPanel extends JPanel implements ImageProcessorInputCompositeInterface {
    public final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private var imageProcessorInput : ImageProcessorInput;
    public function new(imageProcessorInput : ImageProcessorInput) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        initComponents();
        this.imageProcessorInput = imageProcessorInput;
        var numberStringArray : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy([for (index in 0...101) null]);
        numberStringArray[0] = Std.string(-1);
        for (index in 1...100) {
            numberStringArray[index] = Std.string(index);
        }
        this.jComboBox1.setModel(new DefaultComboBoxModel(numberStringArray));
        final araster : Raster = this.imageProcessorInput.getBufferedImageArray()[0].getAlphaRaster();
        if (araster == null) {
            trace("there is no Alpha channel!!!!!!!!!");
        } else {
            trace("Alpha channel found !");
        }
    }

    public function process() : Void {
        new ResizeImageJPanel_Anon_process_1(this).start();
    }

    public function update() : Void {
        new ResizeImageJPanel_Anon_update_1(this).start();
    }

    public function updateFor16Above() : Void {
        new RIJP_Anon_updateFor16Above_1_00fcg5d(this).start();
    }

    public function updateFor16Below() : Void {
        new RIJP_Anon_updateFor16Below_1_0ojo27z(this).start();
    }

    public function getImageProcessorInput() : ImageProcessorInput {
        return this.imageProcessorInput;
    }

    public function setImageProcessorInput(imageProcessorInput : ImageProcessorInput) : Void {
        this.imageProcessorInput = imageProcessorInput;
    }

    private function initComponents() : Void {
        this.jLabel1 = new JLabel();
        this.jComboBox1 = new JComboBox();
        this.aboveJButton = new JButton();
        this.jTextField1 = new JTextField();
        this.jLabel2 = new JLabel();
        this.jLabel3 = new JLabel();
        this.jTextField2 = new JTextField();
        this.updateJButton = new JButton();
        this.floatPercentJTextField = new JTextField();
        this.adjustFor16AboveJButton = new JButton();
        this.adjustFor16BelowJButton = new JButton();
        this.jLabel1.setText("Percent:");
        this.jComboBox1.setModel(new DefaultComboBoxModel(haxe.ds.Vector.fromArrayCopy((["Item 1", "Item 2", "Item 3", "Item 4"] : Array<String>))));
        this.aboveJButton.setText("Process");
        this.aboveJButton.addActionListener(new ResizeImageJPanel_Anon_initComponents_1(this));
        this.jLabel2.setText("Width:");
        this.jLabel3.setText("Height:");
        this.updateJButton.setText("Update");
        this.updateJButton.addActionListener(new ResizeImageJPanel_Anon_initComponents_2(this));
        this.floatPercentJTextField.setText("-1.000000");
        this.floatPercentJTextField.setMinimumSize(new Dimension(120, 22));
        this.adjustFor16AboveJButton.setText("Adjust for 16 Above");
        this.adjustFor16AboveJButton.addActionListener(new ResizeImageJPanel_Anon_initComponents_3(this));
        this.adjustFor16BelowJButton.setText("Adjust for 16 Below");
        this.adjustFor16BelowJButton.addActionListener(new ResizeImageJPanel_Anon_initComponents_4(this));
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(jLabel1).addComponent(jLabel2).addComponent(jLabel3)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addComponent(jComboBox1, 0, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(jTextField1).addComponent(jTextField2)).addPreferredGap(LayoutStyle.ComponentPlacement.UNRELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(floatPercentJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(adjustFor16AboveJButton).addComponent(adjustFor16BelowJButton)).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)).addGroup(layout.createSequentialGroup().addComponent(updateJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(aboveJButton).addGap(0, 250, Short.MAX_VALUE)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel1).addComponent(jComboBox1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(floatPercentJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jTextField1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(jLabel2).addComponent(adjustFor16AboveJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel3).addComponent(jTextField2, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(adjustFor16BelowJButton)).addGap(18, 18, 18).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(aboveJButton).addComponent(updateJButton)).addContainerGap(175, Short.MAX_VALUE)));
    }

    private function aboveJButtonActionPerformed(evt : ActionEvent) : Void {
        this.process();
    }

    private function updateJButtonActionPerformed(evt : ActionEvent) : Void {
        this.update();
    }

    private function adjustFor16AboveJButtonActionPerformed(evt : ActionEvent) : Void {
        this.updateFor16Above();
    }

    private function adjustFor16BelowJButtonActionPerformed(evt : ActionEvent) : Void {
        this.updateFor16Below();
    }

    private var aboveJButton : JButton = null;
    private var adjustFor16AboveJButton : JButton = null;
    private var adjustFor16BelowJButton : JButton = null;
    private var floatPercentJTextField : JTextField = null;
    private var jComboBox1 : JComboBox<String> = null;
    private var jLabel1 : JLabel = null;
    private var jLabel2 : JLabel = null;
    private var jLabel3 : JLabel = null;
    private var jTextField1 : JTextField = null;
    private var jTextField2 : JTextField = null;
    private var updateJButton : JButton = null;
}

